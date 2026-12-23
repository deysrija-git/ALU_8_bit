`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 23:54:18
// Design Name: 
// Module Name: alu_8_bit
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


module alu_8_bit(
input[7:0]a,b,
input [3:0]opcode,
output reg[7:0]alu_result,
output reg carry,
output reg div_by_zero
);

always@(*)begin

div_by_zero=1'b0;  //default
carry=1'b0;

case(opcode)
4'b0000: {carry, alu_result}=a+b;      //addition
4'b0001: {carry, alu_result}=a-b;      //subtraction, carry = 1 means borrow
4'b0010:alu_result=a*b;      //multiplication
4'b0011:begin                //division
        if (b == 0) begin
        alu_result = 8'b00000000;
        div_by_zero = 1'b1;
        end 
        else
        alu_result = a / b;  
        end   
4'b0100:alu_result=a<<b;     //left shift
4'b0101:alu_result=a>>b;     //right shift
4'b0110:alu_result={a[6:0], a[7]}; //rotate left by 1 unit
4'b0111:alu_result={a[0],a[7:1]}; //rotate right by 1 unit
4'b1000:alu_result=a&b;     //bitwise and
4'b1001:alu_result=a|b;     //bitwise or
4'b1010:alu_result=a^b;     //bitwise xor
4'b1011:alu_result=~(a|b);  //bitwise nor
4'b1100:alu_result=~(a&b);  //bitwise nand
4'b1101:alu_result=~(a^b);  //bitwise xnor
4'b1110:begin
      if(a>b)             //Greater comparision          
       alu_result=1'b1;
       else
       alu_result=1'b0;
       end
4'b1111:begin
       if(a==b)           //Equal comparision
       alu_result=1'b1;
       else
       alu_result=1'b0;
       end
default:alu_result=1'bx;
endcase
end
endmodule
