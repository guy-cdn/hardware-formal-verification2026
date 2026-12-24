// A FIFO of 128 words. wptr and rptr are the write and read addresses;
// both wrap around from 127 to 0. count is the number of words in the
// FIFO, 0 to 128, so it needs 8 bits.
module fifo(clk, rst, wr_en, rd_en, din, dout, full, empty);
input            clk, rst, wr_en, rd_en;
input      [7:0] din;
output reg [7:0] dout;
output           full, empty;

reg [7:0] mem [0:127];
reg [6:0] wptr, rptr;
reg [7:0] count;

assign full  = (count == 8'd128);
assign empty = (count == 8'd0);

wire wr = wr_en && !full;    // a write happens
wire rd = rd_en && !empty;   // a read happens

always @(posedge clk)
  if (rst) begin
    wptr <= 7'd0; rptr <= 7'd0; count <= 8'd0; dout <= 8'd0;
  end
  else begin
    if (wr) begin mem[wptr] <= din; wptr <= wptr + 7'd1; end
    if (rd) begin dout <= mem[rptr]; rptr <= rptr + 7'd1; end
    if (wr && !rd) count <= count + 8'd1;
    else if (rd && !wr) count <= count - 8'd1;
  end

// When the two addresses meet, the FIFO is empty or full.
ast: assert property (@(posedge clk) wptr == rptr |-> empty || full);
endmodule
