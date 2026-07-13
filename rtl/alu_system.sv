module alu (
    input  logic [3:0]  a,
    input  logic [3:0]  b,
    input  logic [1:0]  operation,
    output logic [7:0]  result
);
    always_comb begin

    result = 8'b0;

        case(operation)
            2'b00: result = a + b;
            2'b01: result = a - b;
            2'b10: result = a * b;
            2'b11: result = a | b;
        endcase
    end

endmodule

module alu_reg (
    input logic clk,
    input logic [3:0] a,
    input logic [3:0] b,
    input logic [1:0] operation,
    output logic [7:0] stored_result = 0
);

    logic [7:0] alu_result;

    alu my_alu (
        .a(a),
        .b(b),
        .operation(operation),
        .result(alu_result)
    );

    always_ff @(posedge clk) begin
            stored_result <= alu_result;
    end

endmodule