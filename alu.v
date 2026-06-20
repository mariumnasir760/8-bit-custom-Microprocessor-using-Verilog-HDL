
module alu (
    input  [7:0] a,           // Operand A (destination register)
    input  [7:0] b,           // Operand B (source reg or immediate)
    input  [3:0] opcode,      // Operation select
    output reg [7:0] result,  // Final result
    output reg zero,          // 1 when result == 0
    output reg carry          // carry/borrow/shift-out
);

    wire [7:0] add_out, sub_out;
    wire [7:0] and_out, or_out, xor_out, not_out;
    wire [7:0] shl_out, shr_out;
    wire [7:0] shift_out;

    wire add_carry, sub_borrow;
    wire shl_carry, shr_carry, shift_carry;

    ripple_adder_8 ADDER (
        .a    (a),
        .b    (b),
        .cin  (1'b0),
        .sum  (add_out),
        .cout (add_carry)
    );

    subtractor_8 SUBTR (
        .a      (a),
        .b      (b),
        .diff   (sub_out),
        .borrow (sub_borrow)
    );

    // Bitwise AND
    my_and8 AND8 (
        .a (a),
        .b (b),
        .y (and_out)
    );

    // Bitwise OR
    my_or8 OR8 (
        .a (a),
        .b (b),
        .y (or_out)
    );

    // Bitwise XOR
    my_xor8 XOR8 (
        .a (a),
        .b (b),
        .y (xor_out)
    );

    // Bitwise NOT (only uses A)
    my_not8 NOT8 (
        .a (a),
        .y (not_out)
    );

    // Shift Left
    shift_left SHL (
        .a     (a),
        .y     (shl_out),
        .carry (shl_carry)
    );

    // Shift Right
    shift_right SHR (
        .a     (a),
        .y     (shr_out),
        .carry (shr_carry)
    );

    always @(*) begin

        // defaults
        result = 8'b0;
        carry  = 1'b0;
        zero   = 1'b0;

        case (opcode)
            4'b0001: begin result = add_out; carry = add_carry;  end // ADD
            4'b0010: begin result = sub_out; carry = sub_borrow; end // SUB
            4'b0011: begin result = and_out; carry = 1'b0;       end // AND
            4'b0100: begin result = or_out;  carry = 1'b0;       end // OR
            4'b0101: begin result = xor_out; carry = 1'b0;       end // XOR
            4'b0110: begin result = not_out; carry = 1'b0;       end // NOT
            4'b0111: begin result = shl_out; carry = shl_carry;  end // SHL
            4'b1000: begin result = shr_out; carry = shr_carry;  end // SHR
            default: begin result = 8'b0;   carry = 1'b0;       end // NOP/others
        endcase

        zero = ~(result[0] | result[1] | result[2] | result[3] |
                 result[4] | result[5] | result[6] | result[7]);
    end

endmodule