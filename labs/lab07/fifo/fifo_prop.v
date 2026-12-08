// Checker for fifo, attached with bind (see the last lines).
module fifo_prop(clk, rst, push, pop, din, dout, wr_ptr, rd_ptr, count);

parameter  DEPTH = 8;
parameter  WIDTH = 8;
localparam PTRW  = $clog2(DEPTH);

input             clk, rst, push, pop;
input [WIDTH-1:0] din, dout;
input [PTRW-1:0]  wr_ptr, rd_ptr;
input [PTRW:0]    count;

// The environment's promises (as in lab 6).
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == DEPTH |-> pop);

// run_cover.tcl, run_elastic.tcl: the FIFO is full, and its oldest word
// is in the last entry (so the other words wrapped around).
c_wrapped: cover property (@(posedge clk)
             count == DEPTH && rd_ptr == DEPTH-1);

// run_assert.tcl: data integrity (lab 6, example 2).
wire [PTRW-1:0]  k;      // free variable: the entry we watch
reg  [WIDTH-1:0] exp;    // the word last pushed into entry k

m_k_const: assume property (@(posedge clk) 1 ##1 $stable(k));

always @(posedge clk)
  if (rst) exp <= 0;
  else if (push && wr_ptr == k) exp <= din;

a_data: assert property (@(posedge clk)
          pop && rd_ptr == k |-> dout == exp);

// run_proof.tcl: there are never more than DEPTH words.
a_count: assert property (@(posedge clk) count <= DEPTH);

endmodule

bind fifo fifo_prop #(.DEPTH(DEPTH), .WIDTH(WIDTH)) chk (.*);
