// The register file, with a mixer in front of its write data.
// A short credit link (R = 4) keeps the register file itself cheap.
module rf_top(input clk, input rst,
              input we, input [2:0] waddr, input [31:0] din,
              output wready, input stall,
              input [2:0] raddr, output [7:0] rdata);
  wire [7:0] wdata;
  mixer   mx(.clk(clk), .rst(rst), .din(din), .dout(wdata));
  regfile #(.R(4)) rf(.clk(clk), .rst(rst), .we(we), .waddr(waddr),
             .wdata(wdata), .wready(wready), .stall(stall),
             .raddr(raddr), .rdata(rdata));
endmodule
