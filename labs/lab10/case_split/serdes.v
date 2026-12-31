// A serial link: a serializer sends a word in chunks of 4 bits, one
// chunk per cycle, over a one-stage link; a deserializer collects the
// chunks and delivers the word. One word at a time: a new word is
// accepted only after the previous one was delivered.
// mode sets the byte order on the link (set once, at boot):
//   0: as is, 1: bytes reversed, 2: halves swapped, 3: bytes swapped
//   in pairs. The deserializer undoes the same order (each order is
//   its own inverse).
module serdes #(parameter W = 64)
  (input clk, input rst, input [1:0] mode,
   input in_valid, input [W-1:0] in_data, output in_ready,
   output reg out_valid, output reg [W-1:0] out_data);
  localparam B = W / 8;                  // bytes per word (even)
  reg [W-1:0] tx_sh;                     // serializer: chunks to send
  reg [5:0]   tx_left;                   // chunks still to send
  reg         busy;                      // a word is in flight
  reg         lane_v, lane_last;         // the link
  reg [3:0]   lane;
  reg [W-1:0] rx_sh;                     // deserializer: chunks so far
  wire [W-1:0] rx_next = {lane, rx_sh[W-1:4]};
  // The four byte orders, of the input word and of the received word.
  wire [W-1:0] tx_o0, tx_o1, tx_o2, tx_o3, rx_o0, rx_o1, rx_o2, rx_o3;
  genvar i;
  for (i = 0; i < B; i = i + 1) begin : g_byte
    assign tx_o0[8*i +: 8] = in_data[8*i +: 8];
    assign tx_o1[8*i +: 8] = in_data[8*(B-1-i) +: 8];
    assign tx_o2[8*i +: 8] = in_data[8*((i+B/2)%B) +: 8];
    assign tx_o3[8*i +: 8] = in_data[8*(i^1) +: 8];
    assign rx_o0[8*i +: 8] = rx_next[8*i +: 8];
    assign rx_o1[8*i +: 8] = rx_next[8*(B-1-i) +: 8];
    assign rx_o2[8*i +: 8] = rx_next[8*((i+B/2)%B) +: 8];
    assign rx_o3[8*i +: 8] = rx_next[8*(i^1) +: 8];
  end
  wire [W-1:0] tx_word = (mode == 2'd0) ? tx_o0 : (mode == 2'd1) ? tx_o1 :
                         (mode == 2'd2) ? tx_o2 : tx_o3;
  wire [W-1:0] rx_word = (mode == 2'd0) ? rx_o0 : (mode == 2'd1) ? rx_o1 :
                         (mode == 2'd2) ? rx_o2 : rx_o3;
  assign in_ready = !busy;
  always @(posedge clk)
    if (rst) begin
      tx_sh <= 0; tx_left <= 0; busy <= 1'b0;
      lane_v <= 1'b0; lane_last <= 1'b0; lane <= 0;
      rx_sh <= 0; out_valid <= 1'b0; out_data <= 0;
    end else begin
      out_valid <= 1'b0; lane_v <= 1'b0; lane_last <= 1'b0;
      if (in_valid && !busy) begin       // accept a word
        busy <= 1'b1; tx_sh <= tx_word; tx_left <= W / 4;
      end else if (busy && tx_left != 0) begin   // send a chunk
        lane_v <= 1'b1; lane <= tx_sh[3:0]; lane_last <= (tx_left == 1);
        tx_sh <= tx_sh >> 4; tx_left <= tx_left - 1'b1;
      end
      if (lane_v) begin                  // receive a chunk
        rx_sh <= rx_next;
        if (lane_last) begin             // the last one: deliver
          out_valid <= 1'b1; out_data <= rx_word; busy <= 1'b0;
        end
      end
    end
endmodule
