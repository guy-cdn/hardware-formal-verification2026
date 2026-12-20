// A job unit. On start, a complex function of the job parameter x
// computes how many cycles the job takes; the unit is then busy for
// that many cycles.
module job(clk, rst, start, x, busy);
parameter W = 16;
input            clk, rst, start;
input    [W-1:0] x;
output reg       busy;

// The complex part: a multiplier, then a remainder.
// A square mod 7 is always 0, 1, 2 or 4, so a job takes 1, 2, 3 or 5
// cycles.
wire [2*W-1:0] square        = x * x;
wire     [3:0] cycles_needed = square % 7 + 1;

// The cycles left of the current job.
reg [3:0] left;
always @(posedge clk)
  if (rst) begin
    busy <= 1'b0; left <= 4'd0;
  end
  else if (!busy && start) begin
    busy <= 1'b1; left <= cycles_needed;
  end
  else if (busy) begin
    if (left == 4'd1) busy <= 1'b0;
    left <= left - 4'd1;
  end

// A job ends within 5 cycles.
a_done: assert property (@(posedge clk) $rose(busy) |-> ##[1:5] !busy);
endmodule
