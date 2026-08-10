`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Malcolm Mohr
// 
// Create Date: 08/10/2026 03:45:32 PM
// Design Name: Qubit Control Board
// Module Name: top
// Project Name: Qubit Control Board
// Target Devices: Spartan-7 (Arty S7)
// Tool Versions: 2025.2
// Description: 
// 
// Dependencies: iq_stage.v
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top(
    input wire CLK100MHZ,
    
    output wire [7:0] ja,
    output wire [7:0] jb,
    output wire [7:0] jc,
    output wire [7:0] jd
    );
    
    iq_stage (
        .clk(CLK100MHZ)
    );
    
endmodule
