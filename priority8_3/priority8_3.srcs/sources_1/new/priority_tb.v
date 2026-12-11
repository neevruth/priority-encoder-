`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/11/2026 02:35:56 AM
// Design Name: 
// Module Name: priority_tb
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


module priority_tb();
reg En; 
reg [7:0]A ;
wire [2:0]Y;
encode_priority  DUT(En,A,Y);

initial begin
$display("Time | A | Y ");
$display("--------------");
$monitor($time, "A =%b,Y =%b",A,Y);
En = 1'b1;
A = 8'b0000_0001; #10;
A = 8'b0000_001?; #10;
A = 8'b0000_01??; #10;
A = 8'b0000_1???; #10;
A = 8'b0001_????; #10;
A = 8'b001?_????; #10;
A = 8'b01??_????; #10;
A = 8'b1???_????; #10;
$finish;
end 
endmodule
