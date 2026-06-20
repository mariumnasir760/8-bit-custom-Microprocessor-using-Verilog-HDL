module datapath (
    input  clk,
    input  rst,

    input  ir_write,
    input  pc_write,
    input  pc_branch,
    input  reg_write,
    input  mem_read,
    input  mem_write,
    input  mem_to_reg,
    input  alu_src_b,

    output [3:0] opcode,
    output       zero,
    output       carry
);

    reg [7:0] PC;
    reg [7:0] IR;

    reg [7:0] alu_result_reg;
    reg [7:0] mem_data_reg;

    reg zero_reg, carry_reg;

    wire [3:0] op;
    wire [1:0] rd_addr;
    wire [1:0] rs_addr;
    wire [3:0] imm4;

    assign op      = IR[7:4];
    assign rd_addr = IR[3:2];
    assign rs_addr = IR[1:0];
    assign imm4    = IR[3:0];
    assign opcode  = op;

    wire [7:0] instr;
    wire [7:0] rd_data;
    wire [7:0] rs_data;
    wire [7:0] alu_b;
    wire [7:0] alu_out;
    wire [7:0] wb_data;
    wire [7:0] dmem_out;
    wire       alu_zero;
    wire       alu_carry;

    always @(posedge clk or posedge rst) begin
        if (rst)
            PC <= 8'b0;
        else if (pc_write) begin
            if (pc_branch)
                PC <= {4'b0000, imm4};
            else
                PC <= PC + 8'd1;
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            IR <= 8'b0;
        else if (ir_write)
            IR <= instr;
    end

    always @(posedge clk) begin
        alu_result_reg <= alu_out;
        mem_data_reg   <= dmem_out;
        zero_reg       <= alu_zero;
        carry_reg      <= alu_carry;
    end

    assign alu_b = alu_src_b ? {4'b0000, imm4} : rs_data;

    assign wb_data = mem_to_reg ? mem_data_reg : alu_result_reg;

    assign zero  = zero_reg;
    assign carry = carry_reg;

    imem IMEM (
        .addr (PC),
        .data (instr)
    );

    regfile REGFILE (
        .clk     (clk),
        .rst     (rst),
        .we      (reg_write),
        .rd_addr (rd_addr),
        .rs_addr (rs_addr),
        .wd      (wb_data),
        .rd_data (rd_data),
        .rs_data (rs_data)
    );

    alu ALU (
        .a      (rd_data),
        .b      (alu_b),
        .opcode (op),
        .result (alu_out),
        .zero   (alu_zero),
        .carry  (alu_carry)
    );

    dmem DMEM (
        .clk  (clk),
        .we   (mem_write),
        .addr ({4'b0000, imm4}),
        .wd   (rd_data),
        .rd   (dmem_out)
    );

endmodule