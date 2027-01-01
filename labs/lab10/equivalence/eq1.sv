// Example 1: two ways to write the same property, and one that looks
// the same but is not.
// A design with no logic: every signal but the clock is a free input.
module eq1(input clk, input A, input B, input C);
  property P1;
    @(posedge clk) A ##1 B |-> C;
  endproperty
  property P2;
    @(posedge clk) A |=> (B |-> C);
  endproperty
  property P3;
    @(posedge clk) A |=> (B && C);
  endproperty
`ifdef CHECK_P1
  u2: assume property (P2);
  a1: assert property (P1);
`else
  u1: assume property (P1);
  a2: assert property (P2);
  a3: assert property (P3);
`endif
endmodule
