`timescale 1ns / 1ps

module Multiplexer();
	input[3:0] A, B;
	input sel;
	output[7:0] s1, aluout;
	output[3:0] s0;
	output Co;
	
	multiplier mp(s1, A, B);
	four_bit_adder FBa(s0, Co, A, B, 1'b0);
	
	if (sel == 0)
		assign aluout = s0;
	else 
		assign aluout = s1;
 
endmodule
