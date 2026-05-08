`timescale 1ns / 1ps

module ALU_CU (
	input ALUOp1,
	input ALUOp0,
	input [6:0] funct7,
	input [2:0] funct3,
	output reg [3:0] Operation
);

    always @(*) begin
        // Default
        Operation=4'b0000;
        
        case({ALUOp1, ALUOp0})
            // Load/Store (Add)
            2'b00: Operation=4'b0010;
            
            // Branch (Subtract)
            2'b01: Operation=4'b0110;
            
            // R-format
            2'b10: begin
                case ({funct7, funct3})
                    10'b0000000_000: Operation=4'b0010;	// Add
                    10'b0100000_000: Operation=4'b0110;	// Subtract
                    10'b0000000_111: Operation=4'b0000;	// And
                    10'b0000000_110: Operation=4'b0001;	// Or

                    default: Operation=4'b0000;
                endcase
            end
            default: Operation=4'b0000;
        endcase
    end
endmodule