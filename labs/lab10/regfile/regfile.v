// A register file: 32 registers of 32 bits, one write port, one read
// port. Writes wait in a write queue of D entries before they reach
// the registers; the queue writes one entry per cycle into the
// registers, except in cycles where stall is high. A write is accepted
// only when wready is high (the queue is not full). A read returns the
// newest queued write to the register, if there is one, and otherwise
// the register itself.
module regfile #(parameter N = 32, W = 32, A = 5, D = 2)
  (input clk, input rst,
   input we, input [A-1:0] waddr, input [W-1:0] wdata, output wready,
   input stall,
   input [A-1:0] raddr, output reg [W-1:0] rdata);
  localparam P = $clog2(D);              // D must be a power of 2
  reg [W-1:0] regs   [0:N-1];
  reg [A-1:0] q_addr [0:D-1];
  reg [W-1:0] q_data [0:D-1];
  reg [P-1:0] wr_ptr, rd_ptr;            // the queue's tail and head
  reg [P:0]   count;                     // entries in the queue
  integer j, k;
  assign wready = (count != D);
  wire push = we && wready;
  wire pop  = (count != 0) && !stall;
  always @(posedge clk)
    if (rst) begin
      wr_ptr <= 0; rd_ptr <= 0; count <= 0;
      for (j = 0; j < N; j = j + 1) regs[j] <= 0;
      for (j = 0; j < D; j = j + 1) begin
        q_addr[j] <= 0; q_data[j] <= 0;
      end
    end else begin
      if (push) begin
        q_addr[wr_ptr] <= waddr; q_data[wr_ptr] <= wdata;
        wr_ptr <= wr_ptr + 1'b1;
      end
      if (pop) begin
        regs[q_addr[rd_ptr]] <= q_data[rd_ptr];
        rd_ptr <= rd_ptr + 1'b1;
      end
      count <= count + push - pop;
    end
  // The read: from oldest to newest queued entry, the last match wins.
  reg [P-1:0] pos;
  always @* begin
    rdata = regs[raddr];
    for (k = 0; k < D; k = k + 1) begin
      pos = rd_ptr + k;
      if (k < count && q_addr[pos] == raddr) rdata = q_data[pos];
    end
  end
endmodule
