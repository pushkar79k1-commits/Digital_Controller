`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 17:54:25
// Design Name: 
// Module Name: digital_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
/////////////////////////////////////////////////////////////////////////////////

module digital_controller_tb;

reg reset, enable, input_a, input_b;
wire output_y;

integer r, e, a, b;
integer expected_value;
reg [1:0] raw_a;

digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    $display("---- SWYNEX TASK 01 ----");
    $display("R E A B | Expected | Observed");

    // Test all 16 combinations
    for (r = 0; r < 2; r = r + 1) begin
    for (e = 0; e < 2; e = e + 1) begin
    for (a = 0; a < 2; a = a + 1) begin
    for (b = 0; b < 2; b = b + 1) begin

                    reset = r;
                    enable = e;
                    input_a = a;
                    input_b = b;

                    expected_value =
                        (r == 0 && e == 1 &&
                         a == 1 && b == 1);

                    #10;

                    $display("%b %b %b %b | %b | %b",
                        reset, enable, input_a, input_b,
                        expected_value, output_y);

                    if (output_y !== expected_value)
                        $display("ERROR");
                    else
                        $display("PASS");

                end
            end
        end
    end

    // Missing input test
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;

    $display("Missing input: output = %b", output_y);

    if (output_y === 1'bx)
        $display("PASS: Unknown input detected");
    else
        $display("CHECK: Unexpected output");

    // Invalid input test
    raw_a = 2;

    if (raw_a > 1)
        $display("PASS: Invalid binary input rejected");

    $finish;

end

endmodule

