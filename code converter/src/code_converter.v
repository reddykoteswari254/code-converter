`timescale 1ns/1ps

module code_converter (
    input  wire [3:0] binary_in,
    input  wire [3:0] gray_in,
    input  wire       mode,
    output reg  [3:0] result
);

    // mode = 0 : Binary to Gray
    // mode = 1 : Gray to Binary

    always @(*) begin
        if (mode == 1'b0) begin
            // Binary to Gray conversion
            result[3] = binary_in[3];
            result[2] = binary_in[3] ^ binary_in[2];
            result[1] = binary_in[2] ^ binary_in[1];
            result[0] = binary_in[1] ^ binary_in[0];
        end
        else begin
            // Gray to Binary conversion
            result[3] = gray_in[3];
            result[2] = result[3] ^ gray_in[2];
            result[1] = result[2] ^ gray_in[1];
            result[0] = result[1] ^ gray_in[0];
        end
    end

endmodule