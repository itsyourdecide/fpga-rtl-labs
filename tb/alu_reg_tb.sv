`timescale 1ns/1ps

module alu_reg_tb;

    logic clk;
    logic [3:0] a;
    logic [3:0] b;
    logic [7:0] stored_result;
    logic [1:0] operation;

    alu_reg dut(
        .clk(clk),
        .a      (a),
        .b      (b),
        .operation  (operation),
        .stored_result(stored_result)
    );

    initial begin 
        clk = 0;
    end

    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves/alu_reg.vcd");
        $dumpvars(0, alu_reg_tb);

        operation = 0;
        a = 1;
        b = 1;

        @(negedge clk);

        operation = 1;
        a = 3;
        b = 5;

        @(negedge clk);

        operation = 2;
        a = 15;
        b = 7;

        @(negedge clk);

        operation = 3;
        a = 30;
        b = 2;

        @(negedge clk);
        $finish;

    end

endmodule