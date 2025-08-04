module register_file (
    input clk,
    input rst,
    input [1:0] read_reg1,
    input [1:0] read_reg2,
    input [1:0] write_reg,
    input [7:0] write_data,
    input reg_write,
    output reg [7:0] read_data1,
    output reg [7:0] read_data2,
    output wire [7:0] acc_out,
    output wire [7:0] r0_out,
    output wire [7:0] r1_out,
    output wire [7:0] r2_out
);

    reg [7:0] r0, r1, r2, accumulator;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            r0 <= 8'h00;
            r1 <= 8'h00;
            r2 <= 8'h00;
            accumulator <= 8'h00;
        end 
        else if (reg_write) begin
            case (write_reg)
                2'b00: r0 <= write_data;
                2'b01: r1 <= write_data;
                2'b10: r2 <= write_data;
                2'b11: accumulator <= write_data;
                default: ;
            endcase
        end
    end
    always @(*) begin
        case (read_reg1)
            2'b00: read_data1 = r0;
            2'b01: read_data1 = r1;
            2'b10: read_data1 = r2;
            2'b11: read_data1 = accumulator;
            default: read_data1 = 8'h00;
        endcase
    end

    always @(*) begin
        case (read_reg2)
            2'b00: read_data2 = r0;
            2'b01: read_data2 = r1;
            2'b10: read_data2 = r2;
            2'b11: read_data2 = accumulator;
            default: read_data2 = 8'h00;
        endcase
    end

    assign acc_out = accumulator;
    assign r0_out = r0;
    assign r1_out = r1;
    assign r2_out = r2;

endmodule