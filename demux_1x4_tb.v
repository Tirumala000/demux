module demux_1x4_tb;
    reg [1:0] sel;
    reg in;
    wire [3:0] out;

    // Instantiate the demux
    demux_1x4 uut (
        .sel(sel),
        .in(in),
        .out(out)
    );

    initial begin
        $dumpfile("demux_1x4_tb.vcd");
        $dumpvars(0, demux_1x4_tb);
        // Test case 1: sel = 00, in = 1
        sel = 2'b00; in = 1; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 2: sel = 01, in = 1
        sel = 2'b01; in = 1; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 3: sel = 10, in = 1
        sel = 2'b10; in = 1; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 4: sel = 11, in = 1
        sel = 2'b11; in = 1; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 5: sel = 00, in = 0
        sel = 2'b00; in = 0; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 6: sel = 01, in = 0
        sel = 2'b01; in = 0; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 7: sel = 10, in = 0
        sel = 2'b10; in = 0; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);

        // Test case 8: sel = 11, in = 0
        sel = 2'b11; in = 0; #10;
        $display("sel: %b, in: %b, out: %b", sel, in, out);
    end
endmodule
