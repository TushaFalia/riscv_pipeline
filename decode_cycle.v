`include "control_unit.v"
`include "register_file.v"
`include "extend.v"



module decode_cycle(clk,rst, instr_d, pc_d,pcplus4_d, regwrite_w, rd_w, result_w,regwrite_e, resultsrc_e, memwrite_e,branch_e,alusrc_e,
                    alucontrol_e,read_data1_e, read_data2_e,immediate_extend_e,rd_e,pc_e, pcplus4_e,rs1e,rs2e);

input clk, rst, regwrite_w;
input [4:0] rd_w; 
input [31:0] instr_d, pc_d, pcplus4_d, result_w;

wire regwrite_d, resultsrc_d, memwrite_d,branch_d,alusrc_d;
wire [1:0] immsrc_d;
wire [2:0] alucontrol_d; 
wire [31:0] read_data1_d, read_data2_d,immediate_extend_d;


reg regwrite_d_reg, resultsrc_d_reg, memwrite_d_reg,branch_d_reg,alusrc_d_reg;
reg [2:0] alucontrol_d_reg;
reg [31:0] read_data1_d_reg, read_data2_d_reg,immediate_extend_d_reg;
reg [4:0] rd_d_reg,rs1_d_reg,rs2_d_reg;
reg [31:0] pc_d_reg, pcplus4_d_reg;

output regwrite_e, resultsrc_e, memwrite_e,branch_e,alusrc_e;
output [2:0] alucontrol_e; 
output [31:0] read_data1_e, read_data2_e,immediate_extend_e;
output [4:0] rd_e,rs1e,rs2e;
output [31:0] pc_e, pcplus4_e;



control_unit control_unit (
                            .opcode(instr_d[6:0]), 
                            .funct7(instr_d[31:25]), 
                            .funct3(instr_d[14:12]),
                            .immsrc(immsrc_d), 
                            .regwrite(regwrite_d),
                            .alusrc(alusrc_d),
                            .memwrite(memwrite_d),
                            .resultsrc(resultsrc_d),
                            .branch(branch_d),
                            .alucontrol(alucontrol_d)
                            );


register_file register_file (
                                .address1(instr_d[19:15]), 
                                .address2(instr_d[24:20]), 
                                .address3(rd_w), 
                                .enable_write(regwrite_w), 
                                .write_data(result_w), 
                                .read_data1(read_data1_d), 
                                .read_data2(read_data2_d),
                                .clk(clk),
                                .rst(rst)
                                );

extend extend (
                .ex_in(instr_d[31:0]), 
                .immediate_extend(immediate_extend_d), 
                .immsrc(immsrc_d[1])
                );


always @(posedge clk or negedge rst) begin
        if(rst == 1'b0) begin
            regwrite_d_reg <= 1'b0;
            alusrc_d_reg <= 1'b0;
            memwrite_d_reg <= 1'b0;
            resultsrc_d_reg <= 1'b0;
            branch_d_reg <= 1'b0;
            alucontrol_d_reg <= 3'b000;
            read_data1_d_reg <= 32'h00000000; 
            read_data2_d_reg <= 32'h00000000; 
            immediate_extend_d_reg <= 32'h00000000;
            rd_d_reg <= 5'h00;
            pc_d_reg <= 32'h00000000; 
            pcplus4_d_reg <= 32'h00000000;
            rs1_d_reg <= 5'h00;
            rs2_d_reg <= 5'h00;
        end
        else begin
            regwrite_d_reg <= regwrite_d;
            alusrc_d_reg <= alusrc_d;
            memwrite_d_reg <= memwrite_d;
            resultsrc_d_reg <= resultsrc_d;
            branch_d_reg <= branch_d;
            alucontrol_d_reg <= alucontrol_d;
            read_data1_d_reg <= read_data1_d; 
            read_data2_d_reg <= read_data2_d; 
            immediate_extend_d_reg <= immediate_extend_d;
            rd_d_reg <= instr_d[11:7];
            pc_d_reg <= pc_d; 
            pcplus4_d_reg <= pcplus4_d;
            rs1_d_reg <= instr_d[19:15];
            rs2_d_reg <= instr_d[24:20];
        end
    end

    // Output asssign statements
    assign regwrite_e = regwrite_d_reg;
    assign alusrc_e = alusrc_d_reg;
    assign memwrite_e = memwrite_d_reg;
    assign resultsrc_e = resultsrc_d_reg;
    assign branch_e = branch_d_reg;
    assign alucontrol_e = alucontrol_d_reg;
    assign read_data1_e = read_data1_d_reg;
    assign read_data2_e = read_data2_d_reg;
    assign immediate_extend_e = immediate_extend_d_reg;
    assign rd_e = rd_d_reg;
    assign pc_e = pc_d_reg;
    assign pcplus4_e = pcplus4_d_reg;
    assign rs1e = rs1_d_reg;
    assign rs2e = rs2_d_reg;

endmodule 