
module my_not (
    input  a,
    output y
);
    nand (y, a, a);
endmodule

module my_and (
    input  a, b,
    output y
);
    wire nand_out;
    nand (nand_out, a, b);
    nand (y, nand_out, nand_out); // NOT the NAND
endmodule


module my_or (
    input  a, b,
    output y
);
    wire na, nb;
    nand (na, a, a); // NOT A
    nand (nb, b, b); // NOT B
    nand (y, na, nb);
endmodule


module my_xor (
    input  a, b,
    output y
);
    wire n1, n2, n3;
    nand (n1, a, b);
    nand (n2, a, n1);
    nand (n3, b, n1);
    nand (y,  n2, n3);
endmodule


module my_nor (
    input  a, b,
    output y
);
    nor (y, a, b);
endmodule

module my_xnor (
    input  a, b,
    output y
);
    wire xor_out;
    my_xor  XOR0 (.a(a), .b(b), .y(xor_out));
    my_not  NOT0 (.a(xor_out), .y(y));
endmodule


module my_and8 (
    input  [7:0] a, b,
    output [7:0] y
);
    my_and A0(.a(a[0]),.b(b[0]),.y(y[0]));
    my_and A1(.a(a[1]),.b(b[1]),.y(y[1]));
    my_and A2(.a(a[2]),.b(b[2]),.y(y[2]));
    my_and A3(.a(a[3]),.b(b[3]),.y(y[3]));
    my_and A4(.a(a[4]),.b(b[4]),.y(y[4]));
    my_and A5(.a(a[5]),.b(b[5]),.y(y[5]));
    my_and A6(.a(a[6]),.b(b[6]),.y(y[6]));
    my_and A7(.a(a[7]),.b(b[7]),.y(y[7]));
endmodule


module my_or8 (
    input  [7:0] a, b,
    output [7:0] y
);
    my_or O0(.a(a[0]),.b(b[0]),.y(y[0]));
    my_or O1(.a(a[1]),.b(b[1]),.y(y[1]));
    my_or O2(.a(a[2]),.b(b[2]),.y(y[2]));
    my_or O3(.a(a[3]),.b(b[3]),.y(y[3]));
    my_or O4(.a(a[4]),.b(b[4]),.y(y[4]));
    my_or O5(.a(a[5]),.b(b[5]),.y(y[5]));
    my_or O6(.a(a[6]),.b(b[6]),.y(y[6]));
    my_or O7(.a(a[7]),.b(b[7]),.y(y[7]));
endmodule


// -----------------------------------------------------
//  8-bit XOR (bitwise, uses my_xor for each bit)
// -----------------------------------------------------
module my_xor8 (
    input  [7:0] a, b,
    output [7:0] y
);
    my_xor X0(.a(a[0]),.b(b[0]),.y(y[0]));
    my_xor X1(.a(a[1]),.b(b[1]),.y(y[1]));
    my_xor X2(.a(a[2]),.b(b[2]),.y(y[2]));
    my_xor X3(.a(a[3]),.b(b[3]),.y(y[3]));
    my_xor X4(.a(a[4]),.b(b[4]),.y(y[4]));
    my_xor X5(.a(a[5]),.b(b[5]),.y(y[5]));
    my_xor X6(.a(a[6]),.b(b[6]),.y(y[6]));
    my_xor X7(.a(a[7]),.b(b[7]),.y(y[7]));
endmodule

module my_not8 (
    input  [7:0] a,
    output [7:0] y
);
    my_not N0(.a(a[0]),.y(y[0]));
    my_not N1(.a(a[1]),.y(y[1]));
    my_not N2(.a(a[2]),.y(y[2]));
    my_not N3(.a(a[3]),.y(y[3]));
    my_not N4(.a(a[4]),.y(y[4]));
    my_not N5(.a(a[5]),.y(y[5]));
    my_not N6(.a(a[6]),.y(y[6]));
    my_not N7(.a(a[7]),.y(y[7]));
endmodule