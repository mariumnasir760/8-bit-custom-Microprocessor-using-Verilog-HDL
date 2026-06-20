module mux2to1 (
    input  a,
    input  b,
    input  sel,
    output y
);
    wire not_sel;
    wire and0_out, and1_out;

    my_not NOT0 (.a(sel),      .y(not_sel));
    my_and AND0 (.a(not_sel),  .b(a), .y(and0_out));
    my_and AND1 (.a(sel),      .b(b), .y(and1_out));
    my_or  OR0  (.a(and0_out), .b(and1_out), .y(y));

endmodule

module shift_left (
    input  [7:0] a,
    output [7:0] y,
    output       carry
);
    assign y[7] = a[6];
    assign y[6] = a[5];
    assign y[5] = a[4];
    assign y[4] = a[3];
    assign y[3] = a[2];
    assign y[2] = a[1];
    assign y[1] = a[0];
    assign y[0] = 1'b0;

    assign carry = a[7];

endmodule

module shift_right (
    input  [7:0] a,
    output [7:0] y,
    output       carry
);
    assign y[0] = a[1];
    assign y[1] = a[2];
    assign y[2] = a[3];
    assign y[3] = a[4];
    assign y[4] = a[5];
    assign y[5] = a[6];
    assign y[6] = a[7];
    assign y[7] = 1'b0;

    assign carry = a[0];

endmodule

module shifter (
    input  [7:0] a,
    input        dir,
    output [7:0] y,
    output       carry
);
    wire [7:0] shl_out, shr_out;
    wire       shl_carry, shr_carry;

    shift_left  SHL (.a(a), .y(shl_out), .carry(shl_carry));
    shift_right SHR (.a(a), .y(shr_out), .carry(shr_carry));

    mux2to1 MUX0 (.a(shl_out[0]), .b(shr_out[0]), .sel(dir), .y(y[0]));
    mux2to1 MUX1 (.a(shl_out[1]), .b(shr_out[1]), .sel(dir), .y(y[1]));
    mux2to1 MUX2 (.a(shl_out[2]), .b(shr_out[2]), .sel(dir), .y(y[2]));
    mux2to1 MUX3 (.a(shl_out[3]), .b(shr_out[3]), .sel(dir), .y(y[3]));
    mux2to1 MUX4 (.a(shl_out[4]), .b(shr_out[4]), .sel(dir), .y(y[4]));
    mux2to1 MUX5 (.a(shl_out[5]), .b(shr_out[5]), .sel(dir), .y(y[5]));
    mux2to1 MUX6 (.a(shl_out[6]), .b(shr_out[6]), .sel(dir), .y(y[6]));
    mux2to1 MUX7 (.a(shl_out[7]), .b(shr_out[7]), .sel(dir), .y(y[7]));

    mux2to1 MUX_C (.a(shl_carry), .b(shr_carry), .sel(dir), .y(carry));

endmodule