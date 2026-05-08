`timescale 1ns / 1ps

module PC(
    output reg [31:0] PC_out,
    input [31:0] PC_next,
    input clk,
    input reset
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            PC_out <= 32'b0;
        else
            PC_out <= PC_next;
    end

endmodule