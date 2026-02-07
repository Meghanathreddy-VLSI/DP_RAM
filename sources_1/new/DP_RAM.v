`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.01.2026 14:55:16
// Design Name: 
// Module Name: DP_RAM
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module DP_RAM#(parameter n=9,parameter x=8) (input clk1,rst,en1,input [n-1:0] datain1,input [x-1:0]addr1,output reg[n-1:0] dataout1,
input clk2,en2,input[n-1:0]datain2,input[x-1:0]addr2,output reg[n-1:0]dataout2);
reg[n-1:0] mem[0:511];
integer i;
always@(posedge clk1 ) begin
if(!rst) begin
for(i=0;i<512;i=i+1)
mem[i]<=0;
dataout1<=0;
//dataout2<=0;
end
else if(en1)
mem[addr1]<=datain1;

else
dataout1<=mem[addr1];
end
always@(posedge clk2 ) begin
if(!rst)
dataout2<=0;
else if(en2)
mem[addr2]<=datain2;
else
dataout2<=mem[addr2];
end



endmodule
