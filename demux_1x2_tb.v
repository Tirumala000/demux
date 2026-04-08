module demux_1x2_tb;
    reg sel;
    reg in;
    wire [1:0] out;

    // Instantiate the demux_1x2 module
    demux_1x2 uut (
        .sel(sel),
        .in(in),
        .out(out)
    );

    initial begin
        $dumpfile("demux_1x2_tb.vcd");
        $dumpvars(0, demux_1x2_tb);
        // Test case 1: sel = 0, in = 1
        sel = 0; in = 1; #10;
        $display("Test case 1: sel=0, in=1 => out=%b", out);

        // Test case 2: sel = 1, in = 1
        sel = 1; in = 1; #10;
        $display("Test case 2: sel=1, in=1 => out=%b", out);

        // Test case 3: sel = 0, in = 0
        sel = 0; in = 0; #10;
        $display("Test case 3: sel=0, in=0 => out=%b", out);

        // Test case 4: sel = 1, in = 0
        sel = 1; in = 0; #10;
        $display("Test case 4: sel=1, in=0 => out=%b", out);

        $finish;
    end 
endmodule
