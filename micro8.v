module micro8 (
    input clk,   // Main clock signal
    input rst    // Reset — active HIGH, clears everything
);

    // Opcode fed from datapath → control unit
    wire [3:0] opcode;

    // Flags fed from datapath → control unit
    wire zero;
    wire carry;

    // Control signals fed from control unit → datapath
    wire ir_write;
    wire pc_write;
    wire pc_branch;
    wire reg_write;
    wire mem_read;
    wire mem_write;
    wire mem_to_reg;
    wire alu_src_b;
    wire halt;

    control_unit CU (
        .clk        (clk),
        .rst        (rst),

        // inputs from datapath
        .opcode     (opcode),
        .zero       (zero),
        .carry      (carry),

        // outputs to datapath
        .ir_write   (ir_write),
        .pc_write   (pc_write),
        .pc_branch  (pc_branch),
        .reg_write  (reg_write),
        .mem_read   (mem_read),
        .mem_write  (mem_write),
        .mem_to_reg (mem_to_reg),
        .alu_src_b  (alu_src_b),
        .halt       (halt)
    );


    datapath DP (
        .clk        (clk),
        .rst        (rst),

        // inputs from control unit
        .ir_write   (ir_write),
        .pc_write   (pc_write),
        .pc_branch  (pc_branch),
        .reg_write  (reg_write),
        .mem_read   (mem_read),
        .mem_write  (mem_write),
        .mem_to_reg (mem_to_reg),
        .alu_src_b  (alu_src_b),

        // outputs to control unit
        .opcode     (opcode),
        .zero       (zero),
        .carry      (carry)
    );

endmodule