module data_memory (
    input clk,
    input [7:0] address,
    input [7:0] write_data,
    input mem_read,
    input mem_write,
    output reg [7:0] read_data
);

    reg [7:0] memory [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 8'h00;
        
        //default values at memory locations
        memory[8'h80] = 8'hAA;
        memory[8'h81] = 8'hBB;
        memory[8'h82] = 8'hCC; 
    end

    always @(posedge clk) begin
        if (mem_write)
            memory[address] <= write_data;
    end

    always @(*) begin
        if (mem_read)
            read_data = memory[address];
        else
            read_data = 8'h00;
    end

endmodule
