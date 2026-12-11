module dff(
    input D,
    input clk,
    input reset,
    output reg Q
);

    initial begin
        Q <= 1'b0;
    end

    always @(posedge clk, posedge reset) begin
        if (reset)
            Q <= 1'b0;
        else
            Q <= D;
    end

endmodule