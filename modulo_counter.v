module modulo_counter(
    input Reset, Clk, Enable,
    output [2:0] Stages, 
    output Q, NotQ
);

    wire [2:0] Y;
    wire [2:0] Cout;
    wire [2:0] NextStages;
    
    assign NextStages = (Stages == 3'b101) ? 3'b000 : Y;

    full_adder finst0(
        .Cin(1'b0),
        .A(Stages[0]),
        .B(Enable),
        .Y(Y[0]),
        .Cout(Cout[0])
    );

    dff dff0(
        .Reset(Reset),
        .Clk(Clk),
        .Data(NextStages[0]),
        .Q(Stages[0])
    );

    genvar i;   
    generate
        for(i = 1; i < 3; i = i + 1) begin : stage_gen
            full_adder finst(
                .Cin(Cout[i-1]),
                .A(Stages[i]),
                .B(1'b0),
                .Y(Y[i]),
                .Cout(Cout[i])
            );
            
            dff dff(
                .Reset(Reset),
                .Clk(Clk),
                .Data(NextStages[i]),
                .Q(Stages[i])
            );
        end
    endgenerate 

    dff finalinst(
        .Reset(Reset),
        .Clk(Clk),
        .Data((Stages == 3'b101) ? ~Q : Q),
        .Q(Q),
        .NotQ(NotQ)
    );

endmodule