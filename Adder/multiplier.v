`timescale 1ns / 1ps

module multiplier(p, m, q);
	input [3:0] m, q;
	output [7:0] p;
	
	wire [3:0] p0;
	wire [3:0] p1;
	wire [3:0] p2;
	wire [3:0] p3;
	wire c1, c2, c3;
	wire [3:0] s1, s2, s2;
	
	assign p0 = m & {q[0], q[0], q[0], q[0]};
	assign p1 = m & {q[1], q[1], q[1], q[1]};
	assign p2 = m & {q[2], q[2], q[2], q[2]};
	assign p3 = m & {q[3], q[3], q[3], q[3]};
	
	four_bit_adder fba0(.A({1'b0, p0[3:1]}), .B(p1), .Ci(1'b0), .S(s1), .Co(c1));
	four_bit_adder fba1(.A({c1, s1[3:1]}), .B(p2), .Ci(1'b0), .S(s2), .Co(c2));
	four_bit_adder fba2(.A({c2, s2[3:1]}), .B(p3), .Ci(1'b0), .S(s3), .Co(c3));
	
	assign p[7:0] = {c3, s3[3:0], s2[0], s2[0], p0[0]};

endmodule
