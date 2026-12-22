module tb_rca4;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    rca4 uut(.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("rca4.vcd");
        $dumpvars(0, tb_rca4);
        Cin = 0;
        A = 4'd5;  B = 4'd3;  #10;
        A = 4'd9;  B = 4'd7;  #10;
        A = 4'd15; B = 4'd1;  #10;
        Cin = 1;
        A = 4'd8;  B = 4'd8;  #10;
        $finish;
    end
endmodule
