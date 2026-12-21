// Candidate 2: a bit-level mixing function (24 rounds of rotate,
// and, xor and add), as in a hash.
module job(clk, rst, start, x, busy);
input            clk, rst, start;
input     [63:0] x;
output reg       busy;
function [63:0] mix(input [63:0] v);
  integer i;
  begin
    for (i = 0; i < 24; i = i + 1)
      v = ({v[58:0], v[63:59]} ^ (v & {v[52:0], v[63:53]}))
          + {v[31:0], v[63:32]} + 64'h9E3779B97F4A7C15;
    mix = v;
  end
endfunction
wire [63:0] h             = mix(x);
wire  [3:0] cycles_needed = h[3:0];

// The control part (the same in every candidate).
reg [3:0] left;                 // cycles left of the current job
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

// The length computed for the current job, and the cycles it was busy.
reg [3:0] needed, elapsed;
always @(posedge clk)
  if (rst) begin
    needed <= 4'd0; elapsed <= 4'd0;
  end
  else if (!busy && start) begin
    needed <= cycles_needed; elapsed <= 4'd0;
  end
  else if (busy)
    elapsed <= elapsed + 4'd1;

// A job is busy for exactly the number of cycles computed for it.
a_exact: assert property (@(posedge clk) $fell(busy) |-> elapsed == needed);
endmodule
