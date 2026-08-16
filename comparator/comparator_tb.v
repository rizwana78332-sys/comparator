`timescale 1ns/1ps

module comparator_tb;

    reg  [3:0] A;
    reg  [3:0] B;

    wire A_greater;
    wire A_equal;
    wire A_less;

    comparator uut (
        .A(A),
        .B(B),
        .A_greater(A_greater),
        .A_equal(A_equal),
        .A_less(A_less)
    );

    initial begin

        $monitor("Time = %0t | A = %b | B = %b | A>B = %b | A=B = %b | A<B = %b",
                 $time, A, B, A_greater, A_equal, A_less);

        A = 4'b0000; B = 4'b0000; #10;
        A = 4'b0101; B = 4'b0011; #10;
        A = 4'b0010; B = 4'b0110; #10;
        A = 4'b1001; B = 4'b1001; #10;
        A = 4'b1111; B = 4'b0001; #10;

        $finish;
    end

endmodule