`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 10:08:24 PM
// Design Name: 
// Module Name: priority_En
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


module priority_En(A,F,En);
input [3:0]A;
input En;
output reg [1:0]F;

always @(*) begin
if(En==1'b0) begin 
F =2'b00;
end
else begin
case(A)
4'b0001 : F = 2'b00;
4'b001? : F = 2'b01;
4'b01?? : F = 2'b10;
4'b1??? : F = 2'b11;
 default : F = 2'bxx;
 endcase
 end
 end
endmodule
