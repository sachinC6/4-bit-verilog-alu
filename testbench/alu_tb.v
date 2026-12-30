`timescale 1ns/1ps
module alu_tb;
    reg [3:0] A, B;
    reg [2:0] sel;
    wire [3:0] result;
    wire carry, zero;
    reg [4:0] e;
    reg ec;
    integer i, errors = 0;

    alu uut (.A(A), .B(B), .sel(sel), .result(result), .carry(carry), .zero(zero));

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);
        for (i = 0; i < 2048; i = i + 1) begin
            {sel, A, B} = i;
            #10;
            ec = 0;
            case (sel)
                3'b000: begin e = A + B; ec = e[4]; end
                3'b001: e = A - B;
                3'b010: e = A & B;
                3'b011: e = A | B;
                3'b100: e = A ^ B;
                3'b101: e = A;
                default: e = 0;
            endcase
            if (result !== e[3:0] || carry !== ec || zero !== (e[3:0] == 0)) begin
                errors = errors + 1;
                $display("FAIL sel=%b A=%h B=%h result=%h", sel, A, B, result);
            end
        end
        if (errors == 0) $display("TEST PASSED: 2048 vectors, errors=0");
        else $display("TEST FAILED: errors=%0d", errors);
        $finish;
    end
endmodule
