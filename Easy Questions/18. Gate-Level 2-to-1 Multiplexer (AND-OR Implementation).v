module mux2to1_gate(
    input  a,
    input  b,
    input  sel,
    output out
);
	
   	wire w1,w2;
    and (w1,a,~sel);
    and (w2,b,sel);
    or (out,w1,w2);

endmodule
