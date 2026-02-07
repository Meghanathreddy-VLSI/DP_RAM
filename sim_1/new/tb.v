`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.01.2026 15:24:09
// Design Name: 
// Module Name: tb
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


module tb;
parameter n=10;
parameter x=8;
reg clk1,clk2,rst,en1,en2;
reg[n-1:0] datain1;
reg [n-1:0] datain2;
reg[x-1:0]addr1,addr2;
wire [n-1:0] dataout1,dataout2;
 DP_RAM #(.x(x),.n(n)) dut(.clk1(clk1),.clk2(clk2),.rst(rst),.en1(en1),.en2(en2),.datain1(datain1),.datain2(datain2),.addr1(addr1),.addr2(addr2),
 .dataout1(dataout1),.dataout2(dataout2));
 always #5clk1=~clk1;
 always #7clk2=~clk2;
 initial begin
 $monitor($time,("clk1=%0d,clk2=%0d,rst=%0b,en1=%0b,en2=%0b,datain1=%0d,datain2=%0d,addr1=%0d,addr2=%0d,dataout1=%0d,dataout2=%0d"),clk1,clk2,rst,en1
 ,en2,datain1,datain2,addr1,addr2,dataout1,dataout2);
 rst=1;en1=0;en2=0;datain1=0;datain2=0;addr1=0;addr2=0;clk1=0;clk2=0;
 #12 rst=0;
 #8 en1=1;datain1=3'd4;addr1=8'd1;
 #10 en1=1;datain1=3'd1;addr1=8'd2;
 #10 datain1=10'd111;addr1=8'd3;
 #10 datain1=10'd112;addr1=8'd4;
 #10 datain1=10'd113;addr1=8'd5;
 #10 datain1=10'd114;addr1=8'd6;
 #10 datain1=10'd115;addr1=8'd7;
 #10 datain1=10'd116;addr1=8'd8;
 #10 en1=0;addr1=8'd1;
 #10 en1=0;addr1=8'd6;
 #10 en1=0;addr1=8'd2;
 
 /*initial begin
 $monitor($time,("clk1=%0d,clk2=%0d,rst=%0b,en1=%0b,en2=%0b,datain1=%0d,datain2=%0d,addr1=%0d,addr2=%0d,dataout1=%0d,dataout2=%0d"),clk1,clk2,rst,
 en1,en2,datain1,datain2,addr1,addr2,dataout1,dataout2);
 #14 en2=1;addr2=8'd120;datain2=10'd150;
 #28 en2=1;addr2=8'd16;datain2=10'd155;
 #42 en2=0;addr2=8'd120;
 #64 en2=0;addr2=8'd16;
 #78 en2=0;addr2=8'd12;*/
  #30$finish;
 end
 
endmodule
