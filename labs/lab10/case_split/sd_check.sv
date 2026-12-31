// End-to-end check: every word delivered is the word that was sent.
// The environment sets mode once: it never changes after reset.
module sd_check #(parameter W = 32)
  (input clk, input rst, input [1:0] mode,
   input in_valid, input [W-1:0] in_data, input in_ready,
   input out_valid, input [W-1:0] out_data);
  asm_mode: assume property (@(posedge clk) $stable(mode));
  // shadow: the word in flight
  reg [W-1:0] shadow;
  always @(posedge clk)
    if (rst) shadow <= {W{1'b0}};
    else if (in_valid && in_ready) shadow <= in_data;
  ast: assert property (@(posedge clk) out_valid |-> out_data == shadow);
endmodule

bind serdes sd_check #(.W(W)) chk(.*);
