`include "data_memory.v"


module memory_cycle(clk, rst, regwrite_m, resultsrc_m, memwrite_m,alu_result_m, pcplus4_m, writedata_m, rd_m, regwrite_w, resultsrc_w, 
                    read_data_w, alu_result_w, pcplus4_w, rd_w);

 
input clk,rst, regwrite_m, resultsrc_m, memwrite_m; 
input [31:0] alu_result_m, pcplus4_m, writedata_m; 
input [4:0] rd_m;

reg regwrite_m_reg, resultsrc_m_reg; 
reg [31:0] read_data_m_reg, alu_result_m_reg, pcplus4_m_reg;
reg [4:0] rd_m_reg; 

wire [31:0] read_data_m;


output regwrite_w, resultsrc_w; 
output [31:0] read_data_w, alu_result_w, pcplus4_w;
output [4:0] rd_w; 

data_memory data_memory (
                            .address(alu_result_m), 
                            .enable_write(memwrite_m), 
                            .clk(clk), 
                            .rst(rst), 
                            .write_data(writedata_m), 
                            .read_data(read_data_m) 
                            );


always @(posedge clk or negedge rst) begin

    if (rst == 1'b0) begin

        regwrite_m_reg <= 1'b0; 
        resultsrc_m_reg <= 1'b0;
        read_data_m_reg <= 32'h00000000;
        alu_result_m_reg <= 32'h00000000;
        pcplus4_m_reg  <= 32'h00000000;
        rd_m_reg <= 5'b00000;   
        
    end
    else begin
        regwrite_m_reg <= regwrite_m; 
        resultsrc_m_reg <= resultsrc_m;
        read_data_m_reg <= read_data_m;
        alu_result_m_reg <= alu_result_m;
        pcplus4_m_reg  <= pcplus4_m;
        rd_m_reg <= rd_m;
    end
    
end

assign regwrite_w = regwrite_m_reg; 
assign resultsrc_w =  resultsrc_m_reg; 
assign read_data_w = read_data_m_reg; 
assign alu_result_w = alu_result_m_reg; 
assign pcplus4_w = pcplus4_m_reg;
assign rd_w = rd_m_reg; 

endmodule 