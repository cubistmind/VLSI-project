module imem (
    input  wire [31:0] addr,
    output wire [31:0] instruction
);
    reg [31:0] mem [0:1023]; // 4 KB RAM

    initial begin
        $readmemh("instructions.hex", mem);
    end

    assign instruction = mem[addr[11:2]]; // Word-aligned
endmodule