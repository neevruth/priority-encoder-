`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 05:36:23 PM
// Design Name: 
// Module Name: prio_enc_tb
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


module prio_enc_tb();
reg [3:0]A;
reg En; wire [1:0]F;
priority_En  DUT(A,F,En);

initial 
begin
$display("Time | A |F "); 
$monitor ($time,"A = %b,F =%b",A,F);
En = 1;
A = 4'b0000;
 A = 4'b0001; #10;
 A = 4'b001?;  #10;
 A = 4'b01??;  #10;
 A = 4'b1???;  #10;
 $finish; #100;
 end
 

endmodule
