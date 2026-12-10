`timescale 1ns/1ps
module immgen_tb;
reg [31:0] inst;
wire [31:0] imm;
immgen uut(
.inst(inst),
.imm(imm)
);
initial begin
    $dumpfile("immgen_tb.vcd");
    $dumpvars(0,immgen_tb);

        inst = 32'hffb00093;
        #10;

    
        inst = 32'h0021a823;
        #10;

        inst = 32'h12345237;
        #10;
       $finish;
    end
endmodule 