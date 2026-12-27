module up_down_counter(
    input clk,
    input reset,
    input load,
    input [3:0] data_in,
    input direction,
    output [3:0] data_out,
    output reg [3:0] count
);

always @(posedge clk)
begin
    if (!reset)
        count <= 4'd0;

    else if (load)
        count <= data_in;

    else if (direction == 1'b1)
        count <= count + 4'd1;

    else
        count <= count - 4'd1;
end

assign data_out = count;

endmodule
~
~
~
