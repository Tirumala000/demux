module demux_1x8_tb;
    reg [2:0] sel;
    reg in;
    wire [7:0] out;

    // Instantiate the demux_1x8 module
    demux_1x8 uut (
        .sel(sel),
        .in(in),
        .out(out)
    );

    initial begin
        $dumpfile("demux_1x8_tb.vcd");
        $dumpvars(0, demux_1x8_tb);
        
        // Test case 1: sel = 000, in = 1
        sel = 3'b000; in = 1; #10;
        $display("Test case 1: sel=000, in=1 => out=%b", out);

        // Test case 2: sel = 001, in = 1
        sel = 3'b001; in = 1; #10;
        $display("Test case 2: sel=001, in=1 => out=%b", out);

        // Test case 3: sel = 010, in = 1
        sel = 3'b010; in = 1; #10;
        $display("Test case 3: sel=010, in=1 => out=%b", out);

        // Test case 4: sel = 011, in = 1
        sel = 3'b011; in = 1; #10;
        $display("Test case 4: sel=011, in=1 => out=%b", out);

        // Test case 5: sel = 100, in = 1
        sel = 3'b100; in = 1; #10;
        $display("Test case 5: sel=100, in=1 => out=%b", out);

        // Test case 6: sel = 101, in = 1
        sel = 3'b101; in = 1; #10;
        $display("Test case 6: sel=101, in=1 => out=%b", out);

        // Test case 7: sel = 110, in = 1
        sel = 3'b110; in = 1; #10;
        $display("Test case 7: sel=110, in=1 => out=%b", out);

        // Test case 8: sel = 111, in = 1
        sel = 3'b111; in = 1; #10;  
        $display("Test case 8: sel=111, in=1 => out=%b", out);

        // Test case 9: sel = 000, in = 0
        sel = 3'b000; in = 0; #10;
        $display("Test case 9: sel=000, in=0 => out=%b", out);
        // Test case 10: sel = 001, in = 0
        sel = 3'b001; in = 0; #10;
        $display("Test case 10: sel=001, in=0 => out=%b", out);
        // Test case 11: sel = 010, in = 0
        sel = 3'b010; in = 0; #10;
        $display("Test case 11: sel=010, in=0 => out=%b", out);
        // Test case 12: sel = 011, in = 0  
        sel = 3'b011; in = 0; #10;
        $display("Test case 12: sel=011, in=0 => out=%b", out);
        // Test case 13: sel = 100, in = 0
        sel = 3'b100; in = 0; #10;
        $display("Test case 13: sel=100, in=0 => out=%b", out);
        // Test case 14: sel = 101, in = 0
        sel = 3'b101; in = 0; #10;
        $display("Test case 14: sel=101, in=0 => out=%b", out);
        // Test case 15: sel = 110, in = 0
        sel = 3'b110; in = 0; #10;
        $display("Test case 15: sel=110, in=0 => out=%b", out);
        // Test case 16: sel = 111, in = 0  
        sel = 3'b111; in = 0; #10;
        $display("Test case 16: sel=111, in=0 => out=%b", out);
        $finish;
    end
endmodule

