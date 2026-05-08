`timescale 1ns / 1ps

module Data_Mem(
    input clk,                
    input MemWrite,           
    input MemRead,            
    input [31:0] address,     
    input [31:0] write_data,  
    output reg [31:0] read_data 
);

    reg [31:0] Memory [0:31];

    always @(posedge clk) begin
        if (MemWrite) begin
            Memory[address[4:0]] <= write_data; 
        end
        if (MemRead) begin
            read_data <= Memory[address[4:0]]; 
        end
    end

endmodule
