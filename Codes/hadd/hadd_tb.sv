`include "hadd.v"

module hadd_tb();

    reg a;
    reg b;
    wire s;
    wire cy;

    hadd dut(.a(a), .b(b), .s(s), .cy(cy));

    initial begin
        
        $dumpfile("res.vcd");
        $dumpvars(1, hadd_tb);

        $monitor("t=%0t a=%b b=%b s=%b cy=%b", $time, a, b, s, cy);

        #5;
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;

    end

endmodule