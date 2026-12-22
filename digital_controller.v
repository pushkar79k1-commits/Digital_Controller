`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 17:50:53
// Design Name: 
// Module Name: digital_controller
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
//////////////////////////////////////////////////////////////////////////////////

module digital_controller (
    input reset,
    input enable,
    input input_a,
    input input_b,
    output output_y
);

assign output_y = (~reset) & enable & input_a & input_b;

endmodule

