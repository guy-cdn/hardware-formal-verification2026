// Checker for fifo, attached with bind (see the last lines).
module fifo_prop(clk, rst, push, pop, wr_ptr, rd_ptr, count, vld);

parameter  DEPTH = 8;
localparam PTRW  = $clog2(DEPTH);

input             clk, rst, push, pop;
input [PTRW-1:0]  wr_ptr, rd_ptr;
input [PTRW:0]    count;
input [DEPTH-1:0] vld;

// The environment's promises (as in labs 6 and 7).
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == DEPTH |-> pop);

// The property to prove: a full FIFO has every entry valid.
// Valid, but not inductive.
a_full: assert property (@(posedge clk) count == DEPTH |-> &vld);

// Helpers.
// The number of words never exceeds DEPTH.
a_count: assert property (@(posedge clk) count <= DEPTH);

// The write pointer is count entries ahead of the read pointer.
wire [PTRW-1:0] tail = rd_ptr + count;   // mod DEPTH
a_ptrs: assert property (@(posedge clk) wr_ptr == tail);

// Lab 6: vld[i] is 1 exactly for the count entries starting at rd_ptr.
for (genvar i = 0; i < DEPTH; i++) begin : g_entry
  wire [PTRW-1:0] off = i - rd_ptr;     // distance from the head, mod DEPTH
  a_vld: assert property (@(posedge clk) vld[i] == (off < count));
end

endmodule

bind fifo fifo_prop #(.DEPTH(DEPTH)) chk (.*);
