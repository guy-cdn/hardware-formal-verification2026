// The property of ../k_induction, with 32-bit counters.
module counter(clk, rst, c1, c2);

input             clk, rst;
output reg [31:0] c1, c2;

always @(posedge clk)
  if (rst) begin
    c1 <= 32'd0; c2 <= 32'd0;
  end
  else begin
    c1 <= c1 + 32'd1; c2 <= c2 + 32'd1;
  end

ast: assert property (@(posedge clk) &c1 |-> &c2);

endmodule
