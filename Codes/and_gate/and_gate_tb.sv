// `timescale 1ns/1ps
`include "and_gate.v"

module and_tb();

    reg a;
    reg b;
    wire c;

    and_gate dut(.a(a), .b(b), .c(c));

    initial begin

        $dumpfile("res.vcd");
        $dumpvars(1, and_tb);

        $monitor("t=%0t a=%b b=%b c=%b", $time, a, b, c);

        #5;
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;

    end
    
endmodule