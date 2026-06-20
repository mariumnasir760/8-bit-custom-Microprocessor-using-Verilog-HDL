
module half_adder (
    input  a,
    input  b,
    output sum,
    output carry
);
    my_xor XOR0 (.a(a),   .b(b), .y(sum));
    my_and AND0 (.a(a),   .b(b), .y(carry));
endmodule


module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    wire sum1, carry1, carry2;

    half_adder HA0 (
        .a     (a),
        .b     (b),
        .sum   (sum1),
        .carry (carry1)
    );

    half_adder HA1 (
        .a     (sum1),
        .b     (cin),
        .sum   (sum),
        .carry (carry2)
    );

    my_or OR0 (
        .a (carry1),
        .b (carry2),
        .y (cout)
    );

endmodule


module ripple_adder_8 (
    input  [7:0] a,
    input  [7:0] b,
    input        cin,
    output [7:0] sum,
    output       cout
);
    wire [7:0] carry; // carry between each full adder

    full_adder FA0 (.a(a[0]), .b(b[0]), .cin(cin),      .sum(sum[0]), .cout(carry[0]));
    full_adder FA1 (.a(a[1]), .b(b[1]), .cin(carry[0]), .sum(sum[1]), .cout(carry[1]));
    full_adder FA2 (.a(a[2]), .b(b[2]), .cin(carry[1]), .sum(sum[2]), .cout(carry[2]));
    full_adder FA3 (.a(a[3]), .b(b[3]), .cin(carry[2]), .sum(sum[3]), .cout(carry[3]));
    full_adder FA4 (.a(a[4]), .b(b[4]), .cin(carry[3]), .sum(sum[4]), .cout(carry[4]));
    full_adder FA5 (.a(a[5]), .b(b[5]), .cin(carry[4]), .sum(sum[5]), .cout(carry[5]));
    full_adder FA6 (.a(a[6]), .b(b[6]), .cin(carry[5]), .sum(sum[6]), .cout(carry[6]));

    full_adder FA7 (.a(a[7]), .b(b[7]), .cin(carry[6]), .sum(sum[7]), .cout(cout));

endmodule


module subtractor_8 (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] diff,
    output       borrow
);
    wire [7:0] b_inv; 
    my_not8 NOT_B (
        .a (b),
        .y (b_inv)
    );

    ripple_adder_8 ADDER (
        .a    (a),
        .b    (b_inv),
        .cin  (1'b1),
        .sum  (diff),
        .cout (borrow)
    );

endmodule