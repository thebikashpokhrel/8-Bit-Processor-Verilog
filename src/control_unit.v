module control_unit (
    input clk,
    input rst,
    input [7:0] instr_reg,
    input zero_flag,
    input carry_flag,
    
    output reg pc_inc,
    output reg instr_load,
    output reg operand_load,
    output reg [3:0] alu_op,
    output reg [1:0] reg_src1,
    output reg [1:0] reg_src2,
    output reg [1:0] reg_dst,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg [1:0] write_data_sel,
    output reg halt
);

    // FSM States
    parameter S_FETCH           = 3'b000;
    parameter S_DECODE          = 3'b001;
    parameter S_FETCH_OPERAND   = 3'b010;
    parameter S_EXECUTE         = 3'b011;

    reg [2:0] state, next_state;

    // Instruction fields
    wire [3:0] opcode = instr_reg[7:4];
    wire [1:0] dest_field = instr_reg[3:2];
    wire [1:0] src_field = instr_reg[1:0]; 
    always @(*) begin
        case (state)
            S_FETCH: 
                next_state = S_DECODE;
            S_DECODE: begin
                case (opcode)
                    4'h1, 4'h2, 4'h3: // for MVI, LDA, STA operand is needed
                        next_state = S_FETCH_OPERAND;
                    default: // MOV, ALU ops, HLT they are single-byte
                        next_state = S_EXECUTE;
                endcase
            end
            S_FETCH_OPERAND: 
                next_state = S_EXECUTE;
            S_EXECUTE:  
                next_state = S_FETCH;
            default:    
                next_state = S_FETCH;
        endcase
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S_FETCH;
            halt <= 1'b0;
        end else begin
            state <= next_state;
            if (opcode == 4'hF && state == S_EXECUTE) begin
                halt <= 1'b1;
            end
        end
    end

    // Control signals generation
    always @(*) begin
        // Default all outputs low
        pc_inc = 1'b0;
        instr_load = 1'b0;
        operand_load = 1'b0;
        reg_write = 1'b0;
        mem_read = 1'b0;
        mem_write = 1'b0;
        alu_op = 4'b0000;
        reg_src1 = 2'b00;
        reg_src2 = 2'b00;
        reg_dst = 2'b00;
        write_data_sel = 2'b00;

        case (state)
            S_FETCH: begin
                pc_inc = 1'b1;
                instr_load = 1'b1;
            end
            
            S_DECODE: begin
                case (opcode)
                    4'h1, 4'h2, 4'h3: begin // MVI, LDA, STA
                        pc_inc = 1'b1;
                        operand_load = 1'b1;
                    end
                    // Single-byte instructions no control signals here
                endcase
            end

            S_EXECUTE: begin
                case (opcode)
                    4'h0: begin // MOV Rd, Rs
                        reg_write = 1'b1;
                        reg_dst = dest_field;
                        reg_src1 = src_field;
                        write_data_sel = 2'b00;
                    end
                    
                    4'h1: begin // MVI Rd, imm
                        reg_write = 1'b1;
                        reg_dst = src_field;
                        write_data_sel = 2'b11;
                    end
                    
                    4'h2: begin // LDA addr to ACC
                        mem_read = 1'b1;
                        reg_write = 1'b1;
                        reg_dst = 2'b11;
                        write_data_sel = 2'b10;
                    end
                    
                    4'h3: begin // STA addr from ACC
                        mem_write = 1'b1;
                        reg_src1 = 2'b11; 
                    end

                    4'h4, 4'h5, 4'h6, 4'h7, 4'h8: begin
                        reg_write = 1'b1;
                        reg_src1 = 2'b11;
                        reg_src2 = src_field;
                        reg_dst = 2'b11;        // ACC
                        write_data_sel = 2'b01; // alu_result
                        case (opcode)
                            4'h4: alu_op = 4'b0100; // ADD
                            4'h5: alu_op = 4'b0101; // SUB
                            4'h6: alu_op = 4'b0000; // AND
                            4'h7: alu_op = 4'b0001; // OR
                            4'h8: alu_op = 4'b0011; // XOR
                            default: alu_op = 4'b0000;
                        endcase
                    end

                    4'hF: begin
                        // HLT halt signal latched in sequential block
                    end

                    default: begin
                        // Unknown opcode do nothing
                    end
                endcase
            end

            default: begin
            end
        endcase
    end

endmodule
