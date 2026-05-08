`timescale 1ns / 1ps

module IntegratedProcessor(
    input clk,
    input reset
);

    // Wires to connect the modules
    wire [31:0] PC_out, PC_next;
    wire [31:0] instruction_code;
    wire [31:0] instruction;
    wire [31:0] read_data1, read_data2;
    wire [31:0] write_data;
    wire [31:0] immediate_value;
    wire [31:0] ALU_result;
    wire [31:0] ALU_out;
    wire [31:0] data_read;
    wire [31:0] branch_address;
    
    wire [6:0] opcode;
    wire [4:0] rs1, rs2, rd;
    wire [6:0] funct7;
    wire [2:0] funct3;
    
    wire ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, ALUOp1, ALUOp0;
    wire [3:0] ALUOperation;
    
    // Instruction Memory Module (Inst_Mem)
    Inst_Mem IM(
        .PC(PC_out),
        .reset(reset),
        .Instruction_Code(instruction_code)
    );

    // Program Counter (PC)
    PC pc(
        .PC_out(PC_out),
        .PC_next(PC_next),
        .clk(clk),
        .reset(reset)
    );

    // Decoder
    Decoder decoder(
        .instruction_code(instruction_code),
        .opcode(opcode),
        .rs1(rs1),
        .rs2(rs2),
        .rsd(rd),
        .funct7(funct7),
        .funct3(funct3)
    );

    // Immediate Generation (Imm_Gen)
    Imm_Gen imm_gen(
        .instruction(instruction_code),
        .immediate_output(immediate_value)
    );
    
    // Control Unit (CU)
    CU cu(
        .OpCode(opcode),
        .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg),
        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .Branch(Branch),
        .ALUOp1(ALUOp1),
        .ALUOp0(ALUOp0)
    );

    // ALU Control Unit (ALU_CU)
    ALU_CU alu_cu(
        .ALUOp1(ALUOp1),
        .ALUOp0(ALUOp0),
        .funct7(funct7),
        .funct3(funct3),
        .Operation(ALUOperation)
    );

    // Registers
    Registers regs(
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .read_data1(read_data1),
        .read_data2(read_data2),
        .write_data(write_data),
        .RegWrite(RegWrite)
    );

    // ALU
    ALU alu(
        .A(read_data1),
        .B(ALUSrc ? immediate_value : read_data2),
        .Op(ALUOperation),
        .out(ALU_result)
    );

    // Adder for Branch Address Calculation
    Adder adder(
        .A(PC_out),
        .B(immediate_value),
        .Sum(branch_address)
    );

    // Data Memory (Data_Mem)
    Data_Mem data_mem(
        .clk(clk),
        .MemWrite(MemWrite),
        .MemRead(MemRead),
        .address(ALU_result),
        .write_data(read_data2),
        .read_data(data_read)
    );

    // Next Program Counter Calculation (PC + 4 or Branch address)
    assign PC_next = (Branch && ALU_result == 32'b0) ? branch_address : PC_out + 4;

    // Write data selection based on MemtoReg
    assign write_data = MemtoReg ? data_read : ALU_result;

endmodule