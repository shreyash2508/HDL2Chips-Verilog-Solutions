module dff_sync_preset_clear(
    input  clk,
    input  pre,
    input  clr,
    input  d,
    output reg q
);
    always@(posedge clk)begin
        if(clr)begin
            q<=1'b0;
        end
        else if(!clr & pre)begin
            q<=1'b1;
        end
        else if(!clr & !pre)begin
            q<=d;
        end
    end

endmodule
