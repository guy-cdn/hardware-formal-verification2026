// Checker for fifo, WITHOUT a free variable: one assert per entry.
// Attached with bind (see the last line).
module fifo_prop_split(clk, rst, push, pop, rd_ptr, count, vld);

input       clk, rst, push, pop;
input [2:0] rd_ptr;
input [3:0] count;
input [7:0] vld;

// The environment's promises: never pop an empty FIFO; push into a
// full FIFO only together with a pop.
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 4'd0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == 4'd8 |-> pop);

// Requirement: vld[i] is 1 exactly for the count entries starting at
// rd_ptr. Eight asserts: g_entry[0].a_vld ... g_entry[7].a_vld.
for (genvar i = 0; i < 8; i++) begin : g_entry
  wire [2:0] off = i - rd_ptr;   // distance from the head, mod 8
  a_vld: assert property (@(posedge clk) vld[i] == (off < count));
end

endmodule

bind fifo fifo_prop_split chk_split (.*);
