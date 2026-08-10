`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Malcolm Mohr
// 
// Create Date: 08/10/2026 03:45:32 PM
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Revision 0.02 - First dev
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module iq_stage(
        input wire SCLK,
        input wire clk,
        input wire MOSI,
        input wire write_en,
        
        input wire start,
        
        output reg [9:0] i_data,
        output reg [9:0] q_data
    );
    
    reg SCLK_last;
    
    reg [9:0] i_mem [0:63];
    reg [9:0] q_mem [0:63];
    
    reg iq_mode; // Writing to I or Q (0 or 1)
    
    reg [3:0] current_step;
    reg [9:0] current_data;
    reg [5:0] write_addr;
    
    reg [5:0] read_addr;
    
    reg run = 1'b0;
   
    
    always @(posedge clk) begin
        SCLK_last <= SCLK;
        if (write_en) begin
            if ((SCLK_last == 1'b0) && (SCLK == 1'b1)) begin
                current_step <= current_step + 1;
                if (current_step != 4'b1010) begin
                    current_data[current_step] <= MOSI;
                end else begin
                    current_step <= 4'b0;
                    write_addr <= write_addr + 1;
                    if (~write_addr == 6'b0) begin
                        iq_mode <= ~iq_mode;
                    end
                    if (iq_mode) begin
                        i_mem[write_addr] <= current_data;
                    end else begin 
                        q_mem[write_addr] <= current_data;
                    end
                end
            end
        end else begin
            current_step <= 4'b0;
            iq_mode <= 1'b0;
            write_addr <= 6'b0;
        end
        
        if (start) begin
            run <= 1'b1;
        end
        
        if (run) begin
            read_addr <= read_addr + 1;
            i_data <= i_mem[read_addr];
            q_data <= q_mem[read_addr];
            if (~read_addr == 6'b0) begin
                run <= 1'b0;
            end
        end else begin
            read_addr <= 6'b0;
        end
    end
    
    always @(posedge clk) if (write_en && start) $display("VIOLATION: write_en/start overlap at %t", $time);
    
endmodule