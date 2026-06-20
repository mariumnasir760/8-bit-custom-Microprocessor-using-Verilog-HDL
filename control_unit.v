

module control_unit (
    input        clk,
    input        rst,
    input  [3:0] opcode,    // From instruction register
    input        zero,      // Zero flag from ALU
    input        carry,     // Carry flag from ALU
    output reg   ir_write,
    output reg   pc_write,
    output reg   pc_branch,
    output reg   reg_write,
    output reg   mem_read,
    output reg   mem_write,
    output reg   mem_to_reg,
    output reg   alu_src_b,
    output reg   halt
);
    localparam FETCH     = 3'd0;
    localparam DECODE    = 3'd1;
    localparam EXECUTE   = 3'd2;
    localparam MEMORY    = 3'd3;
    localparam WRITEBACK = 3'd4;
    localparam HALTED    = 3'd5;

    localparam NOP   = 4'b0000;
    localparam ADD   = 4'b0001;
    localparam SUB   = 4'b0010;
    localparam AND   = 4'b0011;
    localparam OR    = 4'b0100;
    localparam XOR   = 4'b0101;
    localparam NOT   = 4'b0110;
    localparam SHL   = 4'b0111;
    localparam SHR   = 4'b1000;
    localparam LOAD  = 4'b1001;
    localparam STORE = 4'b1010;
    localparam MOVI  = 4'b1011;
    localparam JMP   = 4'b1100;
    localparam JZ    = 4'b1101;
    localparam JC    = 4'b1110;
    localparam HLT   = 4'b1111;

    reg [2:0] state;
    reg [2:0] next_state;

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= FETCH;
        else
            state <= next_state;
    end

    always @(*) begin
        case (state)

            FETCH:
                next_state = DECODE;

            DECODE:
                next_state = EXECUTE;

            EXECUTE: begin
                case (opcode)
                    LOAD:    next_state = MEMORY;    // needs memory access
                    STORE:   next_state = MEMORY;    // needs memory access
                    HLT:     next_state = HALTED;    // stop forever
                    NOP:     next_state = FETCH;     // do nothing, next instr
                    JMP:     next_state = FETCH;     // jump done in execute
                    JZ:      next_state = FETCH;     // jump done in execute
                    JC:      next_state = FETCH;     // jump done in execute
                    default: next_state = WRITEBACK; // ALU ops need writeback
                endcase
            end

            MEMORY: begin
                if (opcode == LOAD)
                    next_state = WRITEBACK; // LOAD needs writeback
                else
                    next_state = FETCH;     // STORE does not
            end

            WRITEBACK:
                next_state = FETCH;

            HALTED:
                next_state = HALTED; // stay here forever

            default:
                next_state = FETCH;
        endcase
    end

    always @(*) begin

        // Default: turn everything OFF
        ir_write   = 0;
        pc_write   = 0;
        pc_branch  = 0;
        reg_write  = 0;
        mem_read   = 0;
        mem_write  = 0;
        mem_to_reg = 0;
        alu_src_b  = 0;
        halt       = 0;

        case (state)
            FETCH: begin
                ir_write = 1;  // load instruction into IR
                pc_write = 1;  // increment PC
            end
            DECODE: begin
               
            end

            // ------------------------------------------
            EXECUTE: begin
                case (opcode)
                    JMP: begin
                        pc_write  = 1;
                        pc_branch = 1; // jump to immediate
                    end
                    // Jump if zero flag is set
                    JZ: begin
                        if (zero) begin
                            pc_write  = 1;
                            pc_branch = 1;
                        end
                    end
                    // Jump if carry flag is set
                    JC: begin
                        if (carry) begin
                            pc_write  = 1;
                            pc_branch = 1;
                        end
                    end
                    // Move immediate into register
                    MOVI:  alu_src_b = 1; // use immediate as B
                    // Load/Store use immediate as address
                    LOAD:  alu_src_b = 1;
                    STORE: alu_src_b = 1;
                    // All other ALU ops use RS register
                    default: alu_src_b = 0;
                endcase
            end

            // ------------------------------------------
            MEMORY: begin
                if (opcode == LOAD)
                    mem_read  = 1; // read from data memory
                else
                    mem_write = 1; // write to data memory
            end

            // ------------------------------------------
            WRITEBACK: begin
                reg_write  = 1;
                // LOAD writes memory data, others write ALU result
                mem_to_reg = (opcode == LOAD) ? 1 : 0;
            end

            // ------------------------------------------
            HALTED: begin
                halt = 1; // signal simulation to stop
            end

        endcase
    end

endmodule