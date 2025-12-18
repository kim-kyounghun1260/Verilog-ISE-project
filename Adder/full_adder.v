`timescale 1ns / 1ps

module full_adder(S, Co, A, B, Ci);
	
	input A, B, Ci;
	output reg S, Co;

	always @ (A or B or Ci)
	begin
	S = A ^ B ^ C;
	Co = (A & B) | (B & Ci) | (Ci & A);
	end;


endmodule
