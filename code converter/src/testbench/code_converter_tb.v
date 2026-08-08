`timescale 1ns/1ps

module code_converter_tb;

    reg  [3:0] binary_in;
    reg  [3:0] gray_in;
    reg        mode;
    wire [3:0] result;

    code_converter uut (
        .binary_in(binary_in),
        .gray_in(gray_in),
        .mode(mode),
        .result(result)
    );

    initial begin

        $dumpfile("code_converter.vcd");
        $dumpvars(0, code_converter_tb);

        $display("================================================");
        $display("       4-BIT BINARY <-> GRAY CODE CONVERTER");
        $display("================================================");
        $display("Mode  Binary  Gray   Result");
        $display("------------------------------------------------");

        // Binary to Gray
        mode = 1'b0;

        binary_in = 4'b0000;
        gray_in   = 4'b0000;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0001;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0010;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0011;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0100;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0101;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0110;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b0111;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b1000;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        binary_in = 4'b1001;
        #10;
        $display(" B->G   %b    ----    %b", binary_in, result);

        // Gray to Binary
        mode = 1'b1;

        gray_in = 4'b0000;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        gray_in = 4'b0001;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        gray_in = 4'b0011;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        gray_in = 4'b0010;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        gray_in = 4'b0110;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        gray_in = 4'b0111;
        #10;
        $display(" G->B   ----    %b    %b", gray_in, result);

        $display("------------------------------------------------");
        $display("Simulation completed successfully.");
        $display("================================================");

        $finish;
    end

endmodule