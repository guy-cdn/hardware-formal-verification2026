// Example 2: data integrity with a non-deterministic constant.
// Checker for fifo, attached with bind (see the last line).
module fifo_data_prop(clk, rst, push, pop, din, dout,
                      wr_ptr, rd_ptr, count);

input       clk, rst, push, pop;
input [7:0] din, dout;
input [2:0] wr_ptr, rd_ptr;
input [3:0] count;

// The environment's promises (as in Example 1).
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 4'd0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == 4'd8 |-> pop);

wire [2:0] k;      // free variable: the entry we watch
reg  [7:0] exp;    // the word last pushed into entry k

// Hold k constant for the whole run: a non-deterministic constant.
// Demo step 1 disables this assume (see setup_ex2.tcl): a_data then fails.
m_k_const: assume property (@(posedge clk) 1 ##1 $stable(k));

always @(posedge clk)
  if (rst) exp <= 8'd0;
  else if (push && wr_ptr == k) exp <= din;

// Without m_k_const: CEX, length 2 -- a FALSE counterexample (k
//   changes between the push and the pop).
// With m_k_const:    PROVEN.
a_data: assert property (@(posedge clk)
          pop && rd_ptr == k |-> dout == exp);

endmodule

bind fifo fifo_data_prop chk_data (.*);
