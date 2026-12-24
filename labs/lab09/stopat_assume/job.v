// A job unit (the one of ../stopat_no_assume, with one change: a job
// takes 1 to 8 cycles). On start, a hash of the job parameter x and of
// the unit's own state decides how many cycles the job takes; the unit
// is then busy for that many cycles.
module job(clk, rst, start, x, busy);
input            clk, rst, start;
input    [255:0] x;
output reg       busy;

// The complex part: 64 rounds of rotate, and, xor and add on 256 bits.
function [255:0] mix(input [255:0] v);
  integer i;
  begin
    for (i = 0; i < 64; i = i + 1)
      v = ({v[250:0], v[255:251]} ^ (v & {v[244:0], v[255:245]}))
          + {v[127:0], v[255:128]};
    mix = v;
  end
endfunction

wire [3:0] cycles_needed;          // driven below, from the hash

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

// The hash of x and of the unit's state.
wire [255:0] h = mix(x ^ {244'd0, left, needed, elapsed});
// The one change: 3 bits of the hash, plus 1, so 1 to 8.
assign cycles_needed = {1'b0, h[2:0]} + 4'd1;

// A job is busy for exactly the number of cycles computed for it.
a_exact: assert property (@(posedge clk) 1 ##1 $fell(busy) |-> elapsed == needed);

// A job ends within 8 cycles.
a_done: assert property (@(posedge clk) 1 ##1 $rose(busy) |-> ##[1:8] !busy);
endmodule
