module top(
    input btnU, btnC,
    output [6:0]led
);

    ripple_counter ripple(
        .clock(btnC),
        .reset(btnU),
        .S(led[2:0])
    );

    module_counter modulo(
        .clock(btnC),
        .reset(btnU),
        .dout(led[5:3]),
        .Q(led[6])
    );

endmodule