//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

reg [5:0] next;

always @(*) begin
    if (load) begin
        next = load_value;
    end
    else if (en && state != 6'b000000) begin
        next[0] = ~state[0];
        next[1] = state[1] ^ ~state[0];
        next[2] = state[2] ^ (~state[0] & ~state[1]);
        next[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
        next[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
        next[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);
    end
    else begin
        next = state;
    end
end

genvar i;
generate
    for(i = 0; i <= 5; i = i + 1) begin : dff_loop
        dff dff_inst(
            .D(next[i]),
            .Q(state[i]),
            .clk(clk),
            .reset(rst)
        );
    end
endgenerate


endmodule