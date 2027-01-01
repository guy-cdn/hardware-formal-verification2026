// Example 2: one property against three.
module eq2(input clk, input A, input B, input C);
  property P1; @(posedge clk) A ##1 B ##2 C;  endproperty
  property P2; @(posedge clk) A;              endproperty
  property P3; @(posedge clk) 1 ##1 B;        endproperty
  property P4; @(posedge clk) 1 ##3 C;        endproperty
`ifdef CHECK_P1
  u2: assume property (P2);
  u3: assume property (P3);
  u4: assume property (P4);
  a1: assert property (P1);
`else
  u1: assume property (P1);
  a2: assert property (P2);
  a3: assert property (P3);
  a4: assert property (P4);
`endif
endmodule
