module processor (
    input clk,
    input rst
);

    reg [7:0] pc;
    reg [7:0] instr_reg;
    reg [7:0] operand_reg;
    wire [7:0] instr_byte;

    wire pc_inc, instr_load, operand_load;
    wire [3:0] alu_op;
    wire [1:0] reg_src1, reg_src2, reg_dst;
    wire reg_write, mem_read, mem_write;
    wire [1:0] write_data_sel;
    wire halt;

    wire [7:0] reg_data1, reg_data2;
    wire [7:0] acc_out, r0_out, r1_out, r2_out;
    wire [7:0] alu_result;
    wire [7:0] mem_data_out;
    wire zero_flag, carry_flag;

    reg [7:0] write_data;
    always @(*) begin
        case (write_data_sel)
            2'b00: write_data = reg_data1;    // MOV: source register data
            2'b01: write_data = alu_result;   // ALU: result
            2'b10: write_data = mem_data_out; // LDA: memory data
            2'b11: write_data = operand_reg;  // MVI: immediate value
            default: write_data = 8'h00;
        endcase
    end

    control_unit ctrl (
        .clk(clk),
        .rst(rst),
        .instr_reg(instr_reg),
        .zero_flag(zero_flag),
        .carry_flag(carry_flag),
        .pc_inc(pc_inc),
        .instr_load(instr_load),
        .operand_load(operand_load),
        .alu_op(alu_op),
        .reg_src1(reg_src1),
        .reg_src2(reg_src2),
        .reg_dst(reg_dst),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .write_data_sel(write_data_sel),
        .halt(halt)
    );

    program_memory prog_mem (
        .address(pc),
        .instruction(instr_byte)
    );

    register_file reg_file (
        .clk(clk),
        .rst(rst),
        .read_reg1(reg_src1),
        .read_reg2(reg_src2),
        .write_reg(reg_dst),
        .write_data(write_data),
        .reg_write(reg_write),
        .read_data1(reg_data1),
        .read_data2(reg_data2),
        .acc_out(acc_out),
        .r0_out(r0_out),
        .r1_out(r1_out),
        .r2_out(r2_out)
    );

    alu alu_unit (
        .a(acc_out),
        .b(reg_data2),
        .op(alu_op),
        .result(alu_result),
        .zero_flag(zero_flag),
        .carry_flag(carry_flag)
    );

    data_memory data_mem (
        .clk(clk),
        .address(operand_reg),
        .write_data(acc_out),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .read_data(mem_data_out)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 8'h00;
            instr_reg <= 8'h00;
            operand_reg <= 8'h00;
        end else begin
            if (pc_inc) begin
                pc <= pc + 1;
            end
            
            if (instr_load) begin
                instr_reg <= instr_byte;
            end
            
            if (operand_load) begin
                operand_reg <= instr_byte;
            end
        end
    end

endmodule