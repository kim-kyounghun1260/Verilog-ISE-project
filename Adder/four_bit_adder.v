`timescale 1ns / 1ps

module four_bit_adder(S, Co, A, B, Ci);
	input [3:0] A, B;
	input Ci;
	output [3:0] S;
	output Co;
	
	wire c1, c2, c3;
	
	full_adder fa0(S[0], C1, A[0], B[0], ci); 
	full_adder fa1(S[1], c2, A[1], B[1], c1); 
	full_adder fa2(S[2], c3, A[2], B[2], c2); 
	full_adder fa3(S[3], Co, A[3], B[3], c3); 

endmodule
