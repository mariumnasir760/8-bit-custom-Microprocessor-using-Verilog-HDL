module regfile (
    input        clk,
    input        rst,
    input        we,
    input  [1:0] rd_addr,
    input  [1:0] rs_addr,
    input  [7:0] wd,
    output [7:0] rd_data,
    output [7:0] rs_data
);

    reg [7:0] R0;
    reg [7:0] R1;
    reg [7:0] R2;
    reg [7:0] R3;

    always @(posedge clk) begin
        if (rst) begin
            R0 <= 8'b0;
            R1 <= 8'b0;
            R2 <= 8'b0;
            R3 <= 8'b0;
        end
        else if (we) begin
            case (rd_addr)
                2'b00: R0 <= wd;
                2'b01: R1 <= wd;
                2'b10: R2 <= wd;
                2'b11: R3 <= wd;
            endcase
        end
    end

    reg [7:0] rd_out;
    always @(*) begin
        case (rd_addr)
            2'b00: rd_out = R0;
            2'b01: rd_out = R1;
            2'b10: rd_out = R2;
            2'b11: rd_out = R3;
        endcase
    end

    reg [7:0] rs_out;
    always @(*) begin
        case (rs_addr)
            2'b00: rs_out = R0;
            2'b01: rs_out = R1;
            2'b10: rs_out = R2;
            2'b11: rs_out = R3;
        endcase
    end

    assign rd_data = rd_out;
    assign rs_data = rs_out;

endmodule