// A register file: 8 registers of 32 bits, one write port, one read
// port.
// Writes wait in a write queue of D entries before they reach the
// registers; the queue writes one entry per cycle into the registers,
// except in cycles where stall is high.
// Flow control with credits: the writer starts with D credits, one per
// queue entry, and may write only while it has a credit (wready). Each
// write uses up a credit. When an entry leaves the queue, its credit
// goes back to the writer over a link that takes R cycles. The queue
// itself never checks whether it is full: it relies on the credits.
// A read returns the newest queued write to the register, if there is
// one, and otherwise the register itself.
module regfile #(parameter N = 8, W = 32, A = 3, D = 2, R = 16)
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
  reg [P:0]   credits;                   // the writer's credits
  reg [R-1:0] link;                      // credits on their way back
  integer j, k;
  reg [P-1:0] pos;
  assign wready = (credits != 0);
  wire push = we && wready;
  wire pop  = (count != 0) && !stall;
  always @(posedge clk)
    if (rst) begin
      wr_ptr <= 0; rd_ptr <= 0; count <= 0;
      credits <= D; link <= 0;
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
      count   <= count + push - pop;
      link    <= {link[R-2:0], pop};     // a popped entry sends a credit
      credits <= credits - push + link[R-1];
    end
  // The read: from oldest to newest queued entry, the last match wins.
  always @* begin
    rdata = regs[raddr];
    for (k = 0; k < D; k = k + 1) begin
      pos = rd_ptr + k;
      if (k < count && q_addr[pos] == raddr) rdata = q_data[pos];
    end
  end
endmodule
