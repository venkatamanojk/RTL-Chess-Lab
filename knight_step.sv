`timescale 1ns/1ns
// Independent requests. Square address = {rank, file}, with a1 at 0.
// This checks knight geometry and occupancy. King safety is separate.
module knight_step(
  input  logic       clk, own_piece,
  input  logic [5:0] src, dst,
  output logic [2:0] dx, dy,
  output logic       shape_ok, allow,
  output logic [5:0] result_q
);
  wire [2:0] x = src[2:0], y = src[5:3];
  wire [2:0] tx = dst[2:0], ty = dst[5:3];
  assign dx = x > tx ? x - tx : tx - x;
  assign dy = y > ty ? y - ty : ty - y;

  assign shape_ok =
    (dx == 1 && dy == 2) ||
    (dx == 2 && dy == 1);

  assign allow = shape_ok && !own_piece;

  always_ff @(posedge clk) begin
    if (allow) result_q <= dst;
    else       result_q <= src;
  end
endmodule
