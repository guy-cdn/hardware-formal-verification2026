// Two 4-bit counters that always count together.
module counter(clk, rst, c1, c2);

input            clk, rst;
output reg [3:0] c1, c2;

always @(posedge clk)
  if (rst) begin
    c1 <= 4'd0; c2 <= 4'd0;
  end
  else begin
    c1 <= c1 + 4'd1; c2 <= c2 + 4'd1;
  end

// When c1 is all ones, so is c2. Valid, but not inductive.
ast: assert property (@(posedge clk) &c1 |-> &c2);

endmodule
