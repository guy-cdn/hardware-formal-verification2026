// Candidate 3: a 64-bit state register, mixed with x on every cycle;
// the job length is taken from it.
module job(clk, rst, start, x, busy);
input            clk, rst, start;
input     [63:0] x;
output reg       busy;
reg [63:0] s;
wire [63:0] t = s ^ x;
always @(posedge clk)
  if (rst) s <= 64'd0;
  else     s <= ({t[58:0], t[63:59]} ^ (t & {t[52:0], t[63:53]}))
               + {t[31:0], t[63:32]} * t[15:0] + 64'h9E3779B97F4A7C15;
wire [3:0] cycles_needed = s[3:0] ^ s[63:60];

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
