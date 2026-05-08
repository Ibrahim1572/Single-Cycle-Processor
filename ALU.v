module ALU (
    input [31:0] A,         
    input [31:0] B,          
    input [3:0] Op,          
    output reg [31:0] out    
);

    always @(*) begin
        case (Op)
            4'b0000: out = A & B;           
            4'b0001: out = A | B;           
            4'b0010: out = A + B;           
            4'b0110: out = A - B;           
            default: out = 32'b0;           
        endcase
    end

endmodule