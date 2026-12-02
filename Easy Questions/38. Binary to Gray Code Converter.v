module bin2gray_param #(parameter WIDTH = 4) (
    input  [WIDTH-1:0] bin,
    output [WIDTH-1:0] gray
);

    assign gray[3]=bin[3];
    assign gray[2]=bin[3]^bin[2];
    assign gray[1]=bin[2]^bin[1];
    assign gray[0]=bin[1]^bin[0];
    
endmodule
