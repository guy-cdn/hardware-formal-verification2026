// Consistency check for the register file: a read of a register
// returns the last value written to it.
// One register is checked, idx: a free value, the same in every cycle.
// Since idx can be any register, the proof covers all of them.
module rf_check #(parameter W = 32, A = 5)
  (input clk, input rst,
   input we, input [A-1:0] waddr, input [W-1:0] wdata, input wready,
   input [A-1:0] raddr, input [W-1:0] rdata);
  wire [A-1:0] idx;                      // undriven: a free input
  asm_idx: assume property (@(posedge clk) $stable(idx));
  // shadow: the last value written to register idx (a write counts
  // only when wready is high)
  reg [W-1:0] shadow;
  always @(posedge clk)
    if (rst) shadow <= {W{1'b0}};
    else if (we && wready && waddr == idx) shadow <= wdata;
`ifndef SPLIT
  ast: assert property (@(posedge clk) raddr == idx |-> rdata == shadow);
`else
  // The same check, split into one assert per bit.
  genvar i;
  for (i = 0; i < W; i = i + 1) begin : g_bit
    ast: assert property (@(posedge clk)
      raddr == idx |-> rdata[i] == shadow[i]);
  end
`endif
endmodule

bind regfile rf_check #(.W(W), .A(A)) chk(.*);
