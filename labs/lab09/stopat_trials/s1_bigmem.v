// Scaled 1: the job length is read from a 65536-entry table (2M bits)
// written through a port.
module job(clk, rst, start, x, we, waddr, wdata, busy);
input            clk, rst, start, we;
input     [15:0] x, waddr;
input     [31:0] wdata;
output reg       busy;
reg [31:0] table_q [0:65535];
always @(posedge clk) if (we) table_q[waddr] <= wdata;
wire [31:0] entry         = table_q[x];
wire  [3:0] cycles_needed = entry[3:0] ^ entry[31:28];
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
