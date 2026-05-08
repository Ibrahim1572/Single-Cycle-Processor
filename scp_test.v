`timescale 1ns / 1ps

module IntegratedProcessor_tb;

    reg clk;
    reg reset;

    // DUT
    IntegratedProcessor dut (
        .clk(clk),
        .reset(reset)
    );

    // Clock: 10ns period
    always #5 clk = ~clk;

    // Waveform dump (GTKWave)
    initial begin
        $dumpfile("IntegratedProcessor.vcd");
        $dumpvars(0, IntegratedProcessor_tb);
    end

    // Stimulus
    initial begin
        clk = 0;
        reset = 1;

        // hold reset
        #20;
        reset = 0;

        // run simulation
        #300;

        $finish;
    end

endmodule