// Example 3: the consistency check of the register file, as one assert
// and as 8 asserts, one per bit.
module eq3(input clk, input [2:0] raddr, input [2:0] idx,
           input [7:0] rdata, input [7:0] shadow);
  property whole;
    @(posedge clk) raddr == idx |-> rdata == shadow;
  endproperty
  property one_bit(int i);
    @(posedge clk) raddr == idx |-> rdata[i] == shadow[i];
  endproperty
  genvar i;
`ifdef CHECK_WHOLE
  for (i = 0; i < 8; i = i + 1) begin : g_bit
    u: assume property (one_bit(i));
  end
  a: assert property (whole);
`else
  u: assume property (whole);
  for (i = 0; i < 8; i = i + 1) begin : g_bit
    a: assert property (one_bit(i));
  end
`endif
endmodule
