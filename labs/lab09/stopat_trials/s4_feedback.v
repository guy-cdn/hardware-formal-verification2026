// Scaled 4: the length is mixed from the input AND from the control
// state (left, needed, elapsed), so the mixing sits between registers
// the proof needs. 256-bit, 64 rounds.
module job(clk, rst, start, x, busy);
input            clk, rst, start;
input    [255:0] x;
output reg       busy;
function [255:0] mix(input [255:0] v);
  integer i;
  begin
    for (i = 0; i < 64; i = i + 1)
      v = ({v[250:0], v[255:251]} ^ (v & {v[244:0], v[255:245]}))
          + {v[127:0], v[255:128]};
    mix = v;
  end
endfunction
wire [3:0] cycles_needed;   // driven below, after the control state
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

wire [255:0] h             = mix(x ^ {244'd0, left, needed, elapsed});
assign cycles_needed = h[3:0] ^ h[255:252];

// A job is busy for exactly the number of cycles computed for it.
a_exact: assert property (@(posedge clk) $fell(busy) |-> elapsed == needed);
endmodule
