`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.02.2026 15:45:28
// Design Name: 
// Module Name: one_hot_fsm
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

//10110 non overlappning
module one_hot_fsm(
    input clk, rst,
    input in,
    output reg out
    );
    
    reg[4:0] ns, cs;
    
    parameter s0 = 5'b00001,
              s1 = 5'b00010,
              s2 = 5'b00100,
              s3 = 5'b01000,
              s4 = 5'b10000;
              
    //current state logic          
    always @(posedge clk)begin        
        if(rst)begin
            out <= 0;
            cs <= s0;
        end else begin
            cs <= ns;
        end
    end
        
    //next state logic
    always@(clk, in, rst)begin
    case(cs)
        s0:begin
            if(in)begin
                ns <= s1;
                out <= 1'b0;
            end else begin
                ns <= s0;
                out <= 1'b0;
            end
        end
        
        s1:begin
            if(in)begin
                ns <= s1;
                out <= 1'b0;
            end else begin
                ns <= s2;
                out <= 1'b0;
            end
        end
        
        s2:begin
            if(in)begin
                ns <= s3;
                out <= 1'b0;
            end else begin
                ns <= s0;
                out <= 1'b0;
            end
        end
        
        s3:begin
            if(in)begin
                ns <= s4;
                out <= 1'b0;
            end else begin
                ns <= s2;
                out <= 1'b0;
            end
        end
        
        s4:begin
            if(in)begin
                ns <= s1;
                out <= 1'b0;
            end else begin
                ns <= s2;
                out <= 1'b1;
            end
        end
    endcase
    end 
    
endmodule
