`timescale 1ns/1ps

module tb_alu_4bit;
    localparam [2:0] OP_ADD = 3'b000;
    localparam [2:0] OP_SUB = 3'b001;
    localparam [2:0] OP_AND = 3'b010;
    localparam [2:0] OP_OR  = 3'b011;
    localparam [2:0] OP_XOR = 3'b100;
    localparam [2:0] OP_NOT = 3'b101;

    reg [3:0] a;
    reg [3:0] b;
    reg [2:0] opcode;
    wire [3:0] result;
    integer i;
    integer j;

    alu_4bit dut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .result(result)
    );

    task check_result;
        input [2:0] operation;
        input [3:0] left_operand;
        input [3:0] right_operand;
        input [3:0] expected;
        begin
            opcode = operation;
            a = left_operand;
            b = right_operand;
            #1;
            if (result !== expected) begin
                $display("FAIL opcode=%b a=%h b=%h expected=%h got=%h",
                         operation, left_operand, right_operand, expected, result);
                $fatal(1, "ALU result mismatch");
            end
        end
    endtask

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                check_result(OP_ADD, i, j, i + j);
                check_result(OP_SUB, i, j, i - j);
                check_result(OP_AND, i, j, i & j);
                check_result(OP_OR,  i, j, i | j);
                check_result(OP_XOR, i, j, i ^ j);
            end
            check_result(OP_NOT, i, 0, ~i);
        end

        check_result(3'b110, 4'hA, 4'h5, 4'h0);
        check_result(3'b111, 4'hA, 4'h5, 4'h0);

        $display("PASS: all ALU tests completed");
        $finish;
    end
endmodule
