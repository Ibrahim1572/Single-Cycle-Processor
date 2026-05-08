`timescale 1ns / 1ps

module Decoder (
    input [31:0] instruction_code,
    output [6:0] opcode,
    output [4:0] rs1,
    output [4:0] rs2,
    output [4:0] rsd,
    output [6:0] funct7,
    output [2:0] funct3
);

    assign opcode = instruction_code[6:0];
    assign rs1 = instruction_code[19:15];
    assign rs2 = instruction_code[24:20];
    assign rsd = instruction_code[11:7];
    assign funct7 = instruction_code[31:25];
    assign funct3 = instruction_code[14:12];
    
endmodule