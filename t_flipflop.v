module t_flipflop(
    input clock, T, reset,
    output Q, notQ
);

    jk_flipflop jk(
        .clock(clock),
        .J(T),
        .K(T),
        .reset(reset),
        .Q(Q),
        .notQ(notQ)
    );
    
endmodule