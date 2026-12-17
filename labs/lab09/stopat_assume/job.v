// A job unit. On start, a complex function of the job parameters
// p1, p2, p3 computes how many cycles the job takes (1..7); the unit
// is then busy for that many cycles.
module job(clk, rst, start, p1, p2, p3, busy);
input            clk, rst, start;
input      [7:0] p1, p2, p3;
output reg       busy;

// The complex part: 81 rounds of mixing, then a value in 1..7.
reg [63:0] mix;
reg  [3:0] cycles_needed;
integer    i;
always @(*) begin
  mix = 64'h123456789abcdef0;
  for (i = 0; i < 81; i = i + 1)
    mix = (mix + p1 + p2) ^ {p3, mix[63:8]};
  cycles_needed = (mix % 64'd7) + 64'd1;
end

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

// A job ends within 7 cycles.
a_done: assert property (@(posedge clk) $rose(busy) |-> ##[1:7] !busy);
endmodule
