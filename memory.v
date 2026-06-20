module imem (
    input  [7:0] addr,
    output [7:0] data
);

    reg [7:0] mem [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 8'hFF;

        mem[0]  = 8'hB0;
        mem[1]  = 8'h94;
        mem[2]  = 8'h11;
        mem[3]  = 8'h95;
        mem[4]  = 8'h11;
        mem[5]  = 8'h96;
        mem[6]  = 8'h11;
        mem[7]  = 8'h97;
        mem[8]  = 8'h11;
        mem[9]  = 8'hA0;
        mem[10] = 8'h31;
        mem[11] = 8'h41;
        mem[12] = 8'h60;
        mem[13] = 8'hFF;
    end

    assign data = mem[addr];

endmodule


module dmem (
    input        clk,
    input        we,
    input  [7:0] addr,
    input  [7:0] wd,
    output [7:0] rd
);

    reg [7:0] mem [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 8'b0;

        mem[4] = 8'd10;
        mem[5] = 8'd20;
        mem[6] = 8'd30;
        mem[7] = 8'd40;
    end

    always @(posedge clk) begin
        if (we)
            mem[addr] <= wd;
    end

    assign rd = mem[addr];

endmodule