module open_drain(
    input  data_in,
    input  oe,
    output reg out
);

    always@(*)begin
        if(~data_in && oe)begin
            out=1'b0;
        end
        else begin
            out =1'bz;
        end
    end
    
    

endmodule
