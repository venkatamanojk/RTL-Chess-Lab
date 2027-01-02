`timescale 1ns/1ns

// RTL Chess Lab. Use Icarus Verilog 12 or a compatible SystemVerilog simulator.
// iverilog -g2012 -s tb_verify -o verify knight_step.sv tb_verify.sv
// vvp verify
module tb_verify;
  logic clk, own_piece;
  logic [5:0] src, dst;
  wire [2:0] dx, dy;
  wire shape_ok, allow;
  wire [5:0] result_q;
  knight_step dut(.*);

  integer total, errors;
  integer hits[0:5];

  // Occupancy encoding: 0 empty, 1 friendly pawn, 2 enemy pawn.
  // Every transaction supplies a fresh source and target.
  task automatic drive(input logic [5:0] a, b, input integer occupant);
    integer x, y, bin_id;
    logic jump, permitted, bad_gate, bad_write;
    logic [5:0] predicted;
    begin
      // Driver
      clk = 0; src = a; dst = b; own_piece = (occupant == 1);

      // Independent reference. An integer displacement of squared length
      // five must be a one-by-two or two-by-one jump.
      x = int'(a[2:0]) - int'(b[2:0]);
      y = int'(a[5:3]) - int'(b[5:3]);
      jump = (x*x + y*y == 5);
      permitted = jump && (occupant != 1);
      predicted = permitted ? b : a;
      #5 clk = 1;
      #1; // Observe the registered result after nonblocking assignments.

      // Immediate assertions with explicit failure flags.
      bad_gate = 0;
      bad_write = 0;
      assert (allow === permitted) else bad_gate = 1;
      assert (result_q === predicted) else bad_write = 1;

      // Functional coverage of input conditions, independent of correctness.
      bin_id = (jump ? 3 : 0) + occupant;
      hits[bin_id] = hits[bin_id] + 1;

      // Monitor and scoreboard. Record both prediction and observation.
      total = total + 1;
      if (bad_gate || bad_write) errors = errors + 1;
      $display("ROW %0d %0d %b %b %b %b %b %b",total,bin_id,
               permitted,allow,predicted,result_q,bad_gate,bad_write);
      #4 clk = 0;
    end
  endtask

  initial begin
    total = 0; errors = 0;
    for (integer j=0; j<6; j=j+1) hits[j]=0;
    drive(6'd6, 6'd21, 0); // g1 to f3 · Empty
    drive(6'd6, 6'd12, 1); // g1 to e2 · Friendly
    drive(6'd21, 6'd27, 2); // f3 to d4 · Enemy
    drive(6'd6, 6'd22, 0); // g1 to g3 · Empty
    drive(6'd1, 6'd11, 0); // b1 to d2 · Empty
    drive(6'd27, 6'd36, 0); // d4 to e5 · Empty
  end
  final begin
    $display("HITS %0d %0d %0d %0d %0d %0d",hits[0],hits[1],hits[2],hits[3],hits[4],hits[5]);
    $display("SUMMARY %0d %0d", total, errors);
  end
endmodule
