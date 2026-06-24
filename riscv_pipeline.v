`include "fetch_cycle.v"
`include "decode_cycle.v"
`include "execute_cycle.v"
`include "memory_cycle.v"
`include "write_cycle.v"
`include "hazard_unit.v"


module riscv_pipeline(clk, rst);

input clk, rst; 


wire pcsrc_e,regwrite_w, regwrite_e, resultsrc_e,memwrite_e,branch_e,alusrc_e,regwrite_m,resultsrc_m,memwrite_m,resultsrc_w;
wire [1:0] forward_a_e, forward_b_e;
wire [2:0] alucontrol_e;
wire [4:0] rd_w, rd_e,rd_m,rs1e, rs2e; 
wire [31:0] pctarget_e, instr_d, pc_d, pcplus4_d, result_w,read_data1_e, read_data2_e,immediate_extend_e, pc_e,pcplus4_e,alu_result_m,pcplus4_m,
            writedata_m,read_data_w,alu_result_w,pcplus4_w;

fetch_cycle fetch_cycle (
                            .clk(clk), 
                            .rst(rst), 
                            .pcsrc_e(pcsrc_e), 
                            .instr_d(instr_d), 
                            .pc_d(pc_d), 
                            .pcplus4_d(pcplus4_d), 
                            .pctarget_e(pctarget_e) 
                            );

decode_cycle decode_cycle (
                            .clk(clk),
                            .rst(rst), 
                            .instr_d(instr_d), 
                            .pc_d(pc_d),
                            .pcplus4_d(pcplus4_d), 
                            .regwrite_w(regwrite_w), 
                            .rd_w(rd_w), 
                            .result_w(result_w),
                            .regwrite_e(regwrite_e), 
                            .resultsrc_e(resultsrc_e), 
                            .memwrite_e(memwrite_e),
                            .branch_e(branch_e),
                            .alusrc_e(alusrc_e),
                            .alucontrol_e(alucontrol_e),
                            .read_data1_e(read_data1_e), 
                            .read_data2_e(read_data2_e),
                            .immediate_extend_e(immediate_extend_e),
                            .rd_e(rd_e),
                            .pc_e(pc_e), 
                            .pcplus4_e(pcplus4_e),
                            .rs1e(rs1e),
                            .rs2e(rs2e)
                            );


execute_cycle execute_cycle (
                                .clk(clk), 
                                .rst(rst), 
                                .regwrite_e(regwrite_e), 
                                .resultsrc_e(resultsrc_e), 
                                .memwrite_e(memwrite_e),
                                .branch_e(branch_e),
                                .alusrc_e(alusrc_e),
                                .alucontrol_e(alucontrol_e),
                                .read_data1_e(read_data1_e), 
                                .read_data2_e(read_data2_e),
                                .immediate_extend_e(immediate_extend_e),
                                .rd_e(rd_e),
                                .pc_e(pc_e), 
                                .pcplus4_e(pcplus4_e),
                                .pcsrc_e(pcsrc_e),
                                .pctarget_e(pctarget_e),
                                .regwrite_m(regwrite_m), 
                                .resultsrc_m(resultsrc_m), 
                                .memwrite_m(memwrite_m),
                                .alu_result_m(alu_result_m), 
                                .pcplus4_m(pcplus4_m), 
                                .writedata_m(writedata_m), 
                                .rd_m(rd_m),
                                .result_w(result_w),
                                .forward_a_e(forward_a_e), 
                                .forward_b_e(forward_b_e)
                                );


memory_cycle memory_cycle (
                            .clk(clk), 
                            .rst(rst), 
                            .regwrite_m(regwrite_m), 
                            .resultsrc_m(resultsrc_m), 
                            .memwrite_m(memwrite_m),
                            .alu_result_m(alu_result_m), 
                            .pcplus4_m(pcplus4_m), 
                            .writedata_m(writedata_m), 
                            .rd_m(rd_m), 
                            .regwrite_w(regwrite_w), 
                            .resultsrc_w(resultsrc_w), 
                            .read_data_w(read_data_w), 
                            .alu_result_w(alu_result_w), 
                            .pcplus4_w(pcplus4_w), 
                            .rd_w(rd_w)
                            );

write_cycle write_cycle (
                            .clk(clk), 
                            .rst(rst), 
                            .resultsrc_w(resultsrc_w),
                            .read_data_w(read_data_w), 
                            .alu_result_w(alu_result_w), 
                            .pcplus4_w(pcplus4_w), 
                            .result_w(result_w) 
                            );


hazard_unit hazard_unit (
                        .rst(rst),
                        .regwrite_m(regwrite_m),
                        .regwrite_w(regwrite_w),
                        .rd_m(rd_m),
                        .rd_w(rd_w),
                        .rs1e(rs1e),
                        .rs2e(rs2e),
                        .forward_a_e(forward_a_e), 
                        .forward_b_e(forward_b_e)
                        );




endmodule