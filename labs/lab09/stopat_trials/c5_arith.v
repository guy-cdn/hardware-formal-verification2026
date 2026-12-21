// Candidate 5: a chain of arithmetic: two multipliers, an adder, and
// two remainders.
module job(clk, rst, start, x, y, busy);
input            clk, rst, start;
input     [31:0] x, y;
output reg       busy;
wire [63:0] p             = x * x + y * y * 64'd3;
wire [31:0] r             = p % 64'd4294967291;     // a large prime
wire [63:0] q             = r * x;
wire  [3:0] cycles_needed = q % 7 + 1;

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
