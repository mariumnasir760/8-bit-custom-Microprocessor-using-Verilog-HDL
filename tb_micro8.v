`timescale 1ns/1ps
module tb_micro8;

   
    reg clk;
    reg rst;

    // --- Control Unit ---
    wire [2:0] w_state;

    // --- Datapath: Program Counter & Instruction ---
    wire [7:0] w_PC;
    wire [7:0] w_IR;
    wire [3:0] w_op;

    // --- Register File ---
    wire [7:0] w_R0, w_R1, w_R2, w_R3;

    // --- ALU flags ---
    wire       w_zero;
    wire       w_carry;

    // --- Data Memory (spot-check the interesting addresses) ---
    wire [7:0] w_dmem0, w_dmem4, w_dmem5, w_dmem6, w_dmem7;

    
    assign w_state  = DUT.CU.state;
    assign w_PC     = DUT.DP.PC;
    assign w_IR     = DUT.DP.IR;
    assign w_op     = DUT.DP.op;
    assign w_R0     = DUT.DP.REGFILE.R0;
    assign w_R1     = DUT.DP.REGFILE.R1;
    assign w_R2     = DUT.DP.REGFILE.R2;
    assign w_R3     = DUT.DP.REGFILE.R3;
    assign w_zero   = DUT.DP.zero;
    assign w_carry  = DUT.DP.carry;
    assign w_dmem0  = DUT.DP.DMEM.mem[0];
    assign w_dmem4  = DUT.DP.DMEM.mem[4];
    assign w_dmem5  = DUT.DP.DMEM.mem[5];
    assign w_dmem6  = DUT.DP.DMEM.mem[6];
    assign w_dmem7  = DUT.DP.DMEM.mem[7];

    initial clk = 0;
    always  #5 clk = ~clk;

   
    micro8 DUT (
        .clk (clk),
        .rst (rst)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_micro8);   // tb signals  (clk, rst, all w_ wires)
        $dumpvars(0, DUT);         // every signal inside micro8 recursively
    end

   
    initial begin
        rst = 1;
        #20;
        rst = 0;
    end

    
    initial begin
        $display("===========================================================================");
        $display("  MICRO8 Simulation Start");
        $display("  Benchmark: Sum of MEM[4..7] = 10+20+30+40 = 100");
        $display("===========================================================================");
        $display(" Time  | State | PC | IR | Op   | R0  | R1  | R2  | R3  | Z | C");
        $display("---------------------------------------------------------------------------");
    end

   
    always @(posedge clk) begin
        #1;
        $display(" %4t  |  %0d    | %2h | %h | %b | %3d | %3d | %3d | %3d | %b | %b",
            $time,
            w_state,
            w_PC,
            w_IR,
            w_op,
            w_R0, w_R1, w_R2, w_R3,
            w_zero,
            w_carry
        );
    end

   
    always @(posedge clk) begin
        if (w_state == 3'd5) begin
            #10;
            $display("===========================================================================");
            $display("  HLT reached — Simulation Complete!");
            $display("===========================================================================");
            $display("  FINAL REGISTER VALUES:");
            $display("  R0 = %0d (expected: 215 after NOT)", w_R0);
            $display("  R1 = %0d (expected: 40)",            w_R1);
            $display("  R2 = %0d (expected: 0)",             w_R2);
            $display("  R3 = %0d (expected: 0)",             w_R3);
            $display("---");
            $display("  FINAL MEMORY VALUES:");
            $display("  dmem[0] = %0d (expected: 100 — sum stored by STORE)", w_dmem0);
            $display("  dmem[4] = %0d (expected: 10)",  w_dmem4);
            $display("  dmem[5] = %0d (expected: 20)",  w_dmem5);
            $display("  dmem[6] = %0d (expected: 30)",  w_dmem6);
            $display("  dmem[7] = %0d (expected: 40)",  w_dmem7);
            $display("===========================================================================");
            $finish;
        end
    end
    initial begin
        #5000;
        $display("TIMEOUT — simulation ran too long, check for errors");
        $finish;
    end

endmodule