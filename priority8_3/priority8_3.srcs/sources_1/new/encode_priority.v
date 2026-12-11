`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/11/2026 02:28:27 AM
// Design Name: 
// Module Name: encode_priority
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


module encode_priority(En,A,Y);
input [7:0]A;
input En;
output reg [2:0]Y;
always @(*) begin 
if(En==1'b0) begin 
Y = 3'b000;
end
else begin
case(A)
8'b0000_0001 : Y = 3'b000;
8'b0000_001? : Y = 3'b001;
8'b0000_01?? : Y = 3'b010;
8'b0000_1??? : Y = 3'b011;
8'b0001_???? : Y = 3'b100;
8'b001?_???? : Y = 3'b101;
8'b01??_???? : Y = 3'b110;
8'b1???_???? : Y = 3'b111;
default : Y = 3'bxxx;
endcase
end
end
endmodule
