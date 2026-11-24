// Checker for burst, attached with bind (see the last line).
module burst_prop(clk, rst, beat, last);

input clk, rst, beat, last;

// Position of the next beat in its burst.
// MISTAKE: one bit. With one bit, pos is never 3, so the antecedent
// of d_last never holds: d_last is proven without checking anything.
// Demo step 2: change the declaration to  reg [1:0] pos;  and rerun.
reg pos;

always @(posedge clk) begin
  if (rst) begin
    pos <= 2'd0;
  end else if (beat) begin
    pos <= pos + 2'd1;
  end
end

// One-bit pos:  PROVEN (vacuously) -- although burst has a bug.
// Two-bit pos:  CEX, length 4 (beats in cycles 1-4; the 4th beat
//               has no last).
d_last: assert property (@(posedge clk) beat && pos == 2'd3 |-> last);

// Cover the precondition of d_last. (Jasper adds such a cover
// automatically; we write it ourselves to show what it checks.)
// One-bit pos:  UNREACHABLE -- the alarm that d_last checks nothing.
// Two-bit pos:  covered, length 4.
c_pre: cover property (@(posedge clk) beat && pos == 2'd3);

endmodule

bind burst burst_prop chk (.*);
