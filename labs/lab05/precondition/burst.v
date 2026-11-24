// A burst sender: every burst is 4 beats, and last must mark the 4th.
// The environment decides when beats happen (beat is a free input).
//
// BUG: last is raised on the 3rd beat of each burst, not the 4th.
module burst(clk, rst, beat, last);

input clk, rst, beat;
output last;

reg [1:0] k;  // beats sent so far in the current burst

always @(posedge clk) begin
  if (rst) begin
    k <= 2'd0;
  end else if (beat) begin
    k <= k + 2'd1;
  end
end

assign last = beat && (k == 2'd2);  // should be k == 2'd3

endmodule
