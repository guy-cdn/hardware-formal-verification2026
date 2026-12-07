// Example 3: temporal non-determinism -- follow one push.
// Checker for fifo, attached with bind (see the last line).
module fifo_tag_prop(clk, rst, push, pop, din, dout, count);

input       clk, rst, push, pop;
input [7:0] din, dout;
input [3:0] count;

// The environment's promises (as in Example 1).
m_no_underflow: assume property (@(posedge clk)
                  pop |-> count != 4'd0);
m_no_overflow:  assume property (@(posedge clk)
                  push && count == 4'd8 |-> pop);

wire       tag;     // free variable: the push we follow
reg        follow;  // the followed word is in the FIFO
reg  [7:0] word;    // the followed word

// tag rises only on a push into an empty FIFO, and at most once.
m_tag_push: assume property (@(posedge clk)
              tag |-> push && count == 4'd0);
m_tag_once: assume property (@(posedge clk)
              tag |=> always !tag);

always @(posedge clk)
  if (rst)      follow <= 1'b0;
  else if (tag) begin follow <= 1'b1; word <= din; end
  else if (pop) follow <= 1'b0;      // the next pop delivers it

// Requirement: a word pushed into an empty FIFO is the next word
// popped. Expected: PROVEN.
a_first: assert property (@(posedge clk)
           follow && pop |-> dout == word);

// Cover the precondition: a run that follows a word to its pop exists.
c_tag: cover property (@(posedge clk) follow && pop);

endmodule

bind fifo fifo_tag_prop chk_tag (.*);
