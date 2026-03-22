module alu_register #(
    parameter WIDTH = 8
  )(
    input                clk_i,
    input                arstn_i,
    input  [WIDTH-1:0]   first_i,
    input  [WIDTH-1:0]   second_i,
    input  [2:0]         opcode_i,
    output [WIDTH-1:0]   result_o
  );

  reg [WIDTH-1:0] result_reg;
  reg [WIDTH-1:0] alu_comb;

  assign result_o = result_reg;

  always @(*)
  begin
    case (opcode_i)
      3'b000:
        alu_comb = ~(first_i | second_i);                          // NOR
      3'b001:
        alu_comb = first_i & second_i;                             // AND
      3'b010:
        alu_comb = $signed(first_i) + $signed(second_i);           // signed add
      3'b011:
        alu_comb = first_i + second_i;                             // unsigned add
      3'b100:
        alu_comb = ~second_i;                                      // NOT second_i
      3'b101:
        alu_comb = ~(first_i ^ second_i);                          // XNOR
      3'b110:
        alu_comb = {{WIDTH-1{1'b0}}, (second_i == first_i)};       // equality
      3'b111:
        alu_comb = first_i >> second_i;                            // logical right shift
      default:
        alu_comb = {WIDTH{1'b0}};
    endcase
  end

  always @(posedge clk_i or negedge arstn_i)
  begin
    if (!arstn_i)
      result_reg <= {WIDTH{1'b0}};
    else
      result_reg <= alu_comb;
  end

endmodule
