module counter_updown #(
    parameter WIDTH = 4
)(
    input                      clk,
    input                      rst,
    input                      en,
    input                      dir,
    output reg   [WIDTH-1:0]   count
);
    
    always@(posedge clk)begin
        if(rst)begin
            count<=3'b000;
        end
        
        else if(en & dir)begin
            count<=count+1'b1;
        end
        
        else if(en & !dir)begin
            count<=count-1'b1;
        end
        
        else if(!en)begin
            count<=count;
        end
        
    end

endmodule
