module register_file(address1, address2, address3, enable_write, write_data, read_data1, read_data2,clk,rst);

input clk,rst,enable_write;
input [31:0] write_data;
input [4:0] address1, address2, address3;

output [31:0] read_data1, read_data2;


reg [31:0] registers [31:0];


//read
assign read_data1 = (rst == 1'b0) ? 32'h00000000 : registers [address1];
assign read_data2 = (rst == 1'b0) ? 32'h00000000 : registers [address2];

//write
always @(posedge clk ) begin

    if (enable_write & (address3 != 5'h00)) begin
      
      registers [address3] <= write_data; 
    end

    else begin
      
      registers[address3] <= 5'b00000; 

    end
    
end

initial begin
  registers[0] = 32'h00000000; 
  //registers[6] = 32'h00000003;
  //registers[11] = 32'h00000028; 
  //registers[12] = 32'h00000030; 
  //registers[5] = 32'h00000005;
  //registers[7] = 32'h00000000;
  //registers[3] = 32'h00000005;
  //registers[10] = 32'h00000000;
  //registers[9] = 32'h00000001;
end

endmodule 