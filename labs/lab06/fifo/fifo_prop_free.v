// Checker for fifo, WITH a free variable: one assert for all entries.
// Attached with bind (see the last line).
module fifo_prop_free(clk, rst, push, pop, rd_ptr, count, vld);

input       clk, rst, push, pop;
input [2:0] rd_ptr;
input [3:0] count;
input [7:0] vld;

// The environment's promises -- the same as in fifo_prop_split.v.
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 4'd0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == 4'd8 |-> pop);

// The same requirement, with a free index: nothing drives idx, so
// the tool considers every value of idx in every cycle.
wire [2:0] idx;                  // free variable: nothing drives it
wire [2:0] off = idx - rd_ptr;   // idx's distance from the head, mod 8
a_vld: assert property (@(posedge clk) vld[idx] == (off < count));

endmodule

bind fifo fifo_prop_free chk_free (.*);
