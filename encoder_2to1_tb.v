`include "encoder_2to1.v"

module tb;
reg I0, I1;
wire Y;

// Instantiate the encoder
encoder_2to1 dut (
    .I0(I0),
    .I1(I1),
    .Y(Y)
);

initial begin
$display("simulation start");
$monitor("time=%0t I1= %b I0=%b Y=%b",
          $time, I1, I0, Y);
repeat(10)begin
{I0,I1}=$random;
#10;
end
end
endmodule

