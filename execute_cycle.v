//`include "mux.v"
`include "alu.v"
`include "adder1.v"
`include "mux3x1.v"

module execute_cycle(clk, rst, regwrite_e, resultsrc_e, memwrite_e,branch_e,alusrc_e,
                    alucontrol_e,read_data1_e, read_data2_e,immediate_extend_e,rd_e,pc_e, pcplus4_e, pcsrc_e, pctarget_e,regwrite_m, resultsrc_m, 
                    memwrite_m,alu_result_m, pcplus4_m, writedata_m, rd_m,result_w,forward_a_e, forward_b_e);


input clk, rst,regwrite_e, resultsrc_e, memwrite_e,branch_e,alusrc_e;
input [2:0] alucontrol_e; 
input [31:0] read_data1_e, read_data2_e,immediate_extend_e;
input [4:0] rd_e;
input [31:0] pc_e, pcplus4_e, result_w;
input [1:0] forward_a_e, forward_b_e;

output pcsrc_e; 
output [31:0] pctarget_e; 
output regwrite_m, resultsrc_m, memwrite_m; 
output [31:0] alu_result_m, pcplus4_m, writedata_m; 
output [4:0] rd_m;

wire zero_e;
wire [31:0] srcA_e, srcB_e, alu_result_e, writedata_e;


reg regwrite_e_reg, resultsrc_e_reg, memwrite_e_reg; 
reg [31:0] alu_result_e_reg, pcplus4_e_reg, writedata_e_reg; 
reg [4:0] rd_e_reg;


alu alu (
            .in1(srcA_e), 
            .in2(srcB_e), 
            .alucontrol(alucontrol_e), 
            .alu_out(alu_result_e), 
            .o(), 
            .c(), 
            .n(), 
            .z(zero_e)
            );

mux3x1 mux3x1_1 (
               .in1(read_data1_e),
               .in2(result_w),
               .in3(alu_result_m),
               .sel(forward_a_e),
               .out(srcA_e)
               );

mux3x1 mux3x1_2 (
               .in1(read_data2_e),
               .in2(result_w),
               .in3(alu_result_m),
               .sel(forward_b_e),
               .out(writedata_e)
               );

mux mux (
            .in1(writedata_e), 
            .in2(immediate_extend_e), 
            .sel(alusrc_e), 
            .out(srcB_e)
            );


adder1 adder1 (
                .pcplus4(pctarget_e), 
                .in1(pc_e), 
                .in2(immediate_extend_e)
                );

always @(posedge clk or negedge rst) begin

    if (rst == 1'b0) begin

         rd_e_reg  <= 1'b0; 
         regwrite_e_reg <= 1'b0;
         resultsrc_e_reg <= 1'b0;
         memwrite_e_reg <= 1'b0;
         alu_result_e_reg <= 32'h00000000;
         pcplus4_e_reg <= 32'h00000000;
         writedata_e_reg <= 32'h00000000;  

    end
    else begin
         rd_e_reg  <= rd_e; 
         regwrite_e_reg <= regwrite_e;
         resultsrc_e_reg <= resultsrc_e;
         memwrite_e_reg <= memwrite_e;
         alu_result_e_reg <= alu_result_e;
         pcplus4_e_reg <= pcplus4_e;
         writedata_e_reg <= writedata_e;
    end
    
end
assign pcsrc_e =  zero_e & branch_e; // (rst == 1'b0) ? 1'b0 :
//assign writedata_e = read_data2_e;
assign rd_m  = rd_e_reg; 
assign regwrite_m = regwrite_e_reg;
assign resultsrc_m = resultsrc_e_reg;
assign memwrite_m = memwrite_e_reg;
assign alu_result_m = alu_result_e_reg;
assign pcplus4_m = pcplus4_e_reg;
assign writedata_m = writedata_e_reg;

endmodule