module module_counter(
    input clock, reset,
    output [2:0]dout,
    output Q
);

    full_adder a1(
        .A(dout[0]),
        .B(clock),
        .Cin(0)
    );
    
    d_flipflop d1(
        .clock(clock),
        .data((dout == 'b101) ? 0 : a1.Y),
        .Q(dout[0]),
        .reset(reset)
    );
    
    full_adder a2(
        .A(dout[1]),
        .B(0),
        .Cin(a1.Cout)
    );
    
    d_flipflop d2(
        .clock(clock),
        .data((dout == 'b101) ? 0 : a2.Y),
        .Q(dout[1]),
        .reset(reset)
    );
    
    full_adder a3(
        .A(dout[2]),
        .B(0),
        .Cin(a2.Cout)
    );
    
    d_flipflop d3(
        .clock(clock),
        .data((dout == 'b101) ? 0 : a3.Y),
        .Q(dout[2]),
        .reset(reset)
    );
    
    // output flipflop
    d_flipflop d4(
        .clock(clock),
        .data((dout == 'b101) ? d4.notQ : d4.Q), // comparator logic
        .Q(Q),
        .reset(reset)
    );

endmodule 