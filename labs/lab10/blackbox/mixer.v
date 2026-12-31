// Mixes the last four input words: two 32-bit multipliers, then the
// 32-bit result is folded into 8 bits.
module mixer(input clk, input rst, input [31:0] din, output [7:0] dout);
  reg  [31:0] h0, h1, h2, h3;
  wire [31:0] p = h0 * h1 + h2 * h3;
  always @(posedge clk)
    if (rst) begin h0 <= 0; h1 <= 0; h2 <= 0; h3 <= 0; end
    else begin h0 <= din; h1 <= h0; h2 <= h1; h3 <= h2; end
  assign dout = p[31:24] ^ p[23:16] ^ p[15:8] ^ p[7:0];
endmodule
