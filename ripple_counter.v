module ripple_counter(
    input clock, reset,
    output [2:0]S
);

    t_flipflop t1(
        .clock(clock),
        .T(1'b1),
        .reset(reset),
        .Q(S[0])
    );
    
    t_flipflop t2(
        .clock(S[0]),
        .T(1'b1),
        .reset(reset),
        .Q(S[1])
    );
    
    t_flipflop t3(
        .clock(S[1]),
        .T(1'b1),
        .reset(reset),
        .Q(S[2])
    );

endmodule