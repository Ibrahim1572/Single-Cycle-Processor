`timescale 1ns / 1ps

module CU(
    input [6:0] OpCode,
    output reg ALUSrc,
    output reg MemtoReg,
    output reg RegWrite,
    output reg MemRead,
    output reg MemWrite,
    output reg Branch,
    output reg ALUOp1,
    output reg ALUOp0
);

always @(*) begin
    // default values
    ALUSrc = 0;
    MemtoReg = 0;
    RegWrite = 0;
    MemRead = 0;
    MemWrite = 0;
    Branch = 0;
    ALUOp1 = 0;
    ALUOp0 = 0;

    case (OpCode)

        // R-type
        7'b0110011: begin
            ALUSrc = 0;
            MemtoReg = 0;
            RegWrite = 1;
            MemRead = 0;
            MemWrite = 0;
            Branch = 0;
            ALUOp1 = 1;
            ALUOp0 = 0;
        end

        // Load word
        7'b0000011: begin
            ALUSrc = 1;
            MemtoReg = 1;
            RegWrite = 1;
            MemRead = 1;
            MemWrite = 0;
            Branch = 0;
            ALUOp1 = 0;
            ALUOp0 = 0;
        end

        // Store word
        7'b0100011: begin
            ALUSrc = 1;
            MemtoReg = 1'bx;
            RegWrite = 0;
            MemRead = 0;
            MemWrite = 1;
            Branch = 0;
            ALUOp1 = 0;
            ALUOp0 = 0;
        end

        // Branch
        7'b1100011: begin
            ALUSrc = 0;
            MemtoReg = 1'bx;
            RegWrite = 0;
            MemRead = 0;
            MemWrite = 0;
            Branch = 1;
            ALUOp1 = 0;
            ALUOp0 = 1;
        end

        default: begin
            // safe defaults already set
        end

    endcase
end

endmodule