module alu_4bit_tb;

reg [3:0] A, B;
reg [2:0] sel;
wire [3:0] Y;
wire carry;

alu_4bit DUT (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry)
);

initial begin
    A = 4'b0011; B = 4'b0001; sel = 3'b000; #10;
    A = 4'b0100; B = 4'b0010; sel = 3'b001; #10;
    A = 4'b1010; B = 4'b1100; sel = 3'b010; #10;
    A = 4'b1010; B = 4'b0101; sel = 3'b011; #10;
    A = 4'b1111; B = 4'b0001; sel = 3'b100; #10;
    $finish;
end

endmodule