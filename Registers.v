`timescale 1ns / 1ps

module Registers(
    input  [4:0]  rs1,
    input  [4:0]  rs2,
    input  [4:0]  rd,
    input  [31:0] write_data,
    input         RegWrite,

    output [31:0] read_data1,
    output [31:0] read_data2
);

    // 32 registers, each 32-bit
    reg [31:0] reg_file [31:0];

    integer i;

    // Read operations (combinational)
    assign read_data1 = (rs1 == 0) ? 32'b0 : reg_file[rs1];
    assign read_data2 = (rs2 == 0) ? 32'b0 : reg_file[rs2];

    // Write operation (synchronous)
    always @(*) begin
        if (RegWrite && rd != 0) begin
            reg_file[rd] = write_data;
        end
    end

    // Optional: initialize registers to 0
    initial begin
        for (i = 0; i < 32; i = i + 1)
            reg_file[i] = 32'b0;
    end

endmodule