`timescale 1ns/1ps

module alu_register_tb;
  localparam WIDTH = 8;

  reg                clk_i;
  reg                arstn_i;
  reg  [WIDTH-1:0]   first_i;
  reg  [WIDTH-1:0]   second_i;
  reg  [2:0]         opcode_i;
  wire [WIDTH-1:0]   result_o;

  alu_register #(.WIDTH(WIDTH)) dut (
                 .clk_i   (clk_i),
                 .arstn_i (arstn_i),
                 .first_i (first_i),
                 .second_i(second_i),
                 .opcode_i(opcode_i),
                 .result_o(result_o)
               );

  initial
    clk_i = 0;
  always #5 clk_i = ~clk_i;

  initial
  begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_register_tb);

    arstn_i = 0;
    first_i = 0;
    second_i = 0;
    opcode_i = 0;
    #7;
    arstn_i = 1;
    @(posedge clk_i);
    #1;

    // 3'b000
    first_i = 8'hF0;
    second_i = 8'h0F;
    opcode_i = 3'b000;
    @(posedge clk_i);
    #1;
    $display("op=000 res=%0h (exp=%0h)", result_o, ~(8'hF0 | 8'h0F));

    // 3'b001
    first_i = 8'hF0;
    second_i = 8'hAA;
    opcode_i = 3'b001;
    @(posedge clk_i);
    #1;
    $display("op=001 res=%0h (exp=%0h)", result_o, 8'hF0 & 8'hAA);

    // 3'b010
    first_i = 8'hFE;
    second_i = 8'h02;
    opcode_i = 3'b010;
    @(posedge clk_i);
    #1;
    $display("op=010 res=%0h (exp=%0h)", result_o, 8'h00);

    // 3'b011
    first_i = 8'hFF;
    second_i = 8'h01;
    opcode_i = 3'b011;
    @(posedge clk_i);
    #1;
    $display("op=011 res=%0h (exp=%0h)", result_o, 8'h00);

    // 3'b100
    first_i = 8'h00;
    second_i = 8'hAA;
    opcode_i = 3'b100;
    @(posedge clk_i);
    #1;
    $display("op=100 res=%0h (exp=%0h)", result_o, ~8'hAA);

    // 3'b101
    first_i = 8'hF0;
    second_i = 8'h0F;
    opcode_i = 3'b101;
    @(posedge clk_i);
    #1;
    $display("op=101 res=%0h (exp=%0h)", result_o, ~(8'hF0 ^ 8'h0F));

    // 3'b110
    first_i = 8'h42;
    second_i = 8'h42;
    opcode_i = 3'b110;
    @(posedge clk_i);
    #1;
    $display("op=110 res=%0h (exp=1)", result_o);

    // 3'b111
    first_i = 8'hF0;
    second_i = 8'h04;
    opcode_i = 3'b111;
    @(posedge clk_i);
    #1;
    $display("op=111 res=%0h (exp=%0h)", result_o, 8'hF0 >> 4);

    // async reset
    first_i = 8'hFF;
    second_i = 8'hFF;
    opcode_i = 3'b001;
    #3;
    arstn_i = 0;
    #1;
    $display("reset res=%0h (exp=0)", result_o);
    arstn_i = 1;

    #20;
    $finish;
  end
endmodule
