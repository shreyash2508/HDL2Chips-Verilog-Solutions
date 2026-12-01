module comparator_param #(parameter WIDTH = 8) (
    input  [WIDTH-1:0] a,
    input  [WIDTH-1:0] b,
    input              is_signed,
    output reg             eq,
    output reg            lt,
    output reg            gt
);
    // Implement parameterized magnitude comparator
    always@(*)begin
        if(!is_signed)begin
            if(a==b)begin
                eq<=1'b1;
            end
            else begin
                eq<=1'b0;
            end
            if(a<b)begin
                lt<=1'b1;
            end
            else begin
                lt<=1'b0;
            end
            if(a>b)begin
                gt<=1'b1;
            end
            else begin
                gt<=1'b0;
            end
        end
        	else begin

            if ($signed(a) == $signed(b)) begin
                eq = 1'b1;
            end
            else begin
                eq = 1'b0;
            end

            if ($signed(a) < $signed(b)) begin
                lt = 1'b1;
            end
            else begin
                lt = 1'b0;
            end

            if ($signed(a) > $signed(b)) begin
                gt = 1'b1;
            end
            else begin
                gt = 1'b0;
            end
        end
    end

endmodule
