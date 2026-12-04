//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    
    wire [5:0] Cout;
    wire [5:0] adder_output;
    wire [5:0] next;
    
    assign next = (state == 6'd59) ? 6'b000000 : adder_output;

    full_adder finst0(
        .Cin(1'b0),
        .A(state[0]),
        .B(en),
        .Y(adder_output[0]),
        .Cout(Cout[0])
    );

    dff dff(
        .reset(rst),
        .clk(clk),
        .D(next[0]),
        .Q(state[0])
    );

    genvar i;   
    generate
        for(i = 1; i <= 5; i = i + 1) begin : stage_gen
            full_adder finst(
                .Cin(Cout[i-1]),
                .A(state[i]),
                .B(1'b0),
                .Y(adder_output[i]),
                .Cout(Cout[i])
            );
            
            dff dff(
                .reset(rst),
                .clk(clk),
                .D(next[i]),
                .Q(state[i])
            );
        end
    endgenerate 

endmodule
