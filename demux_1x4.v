module demux_1x4 (
    input wire [1:0] sel,
    input wire in,
    output reg [3:0] out
);
    always @(*) begin
        out = 4'b0000; // Default output
        case (sel)
            2'b00: out[0] = in; // Route to output 0
            2'b01: out[1] = in; // Route to output 1
            2'b10: out[2] = in; // Route to output 2
            2'b11: out[3] = in; // Route to output 3
            default: out = 4'b0000; // Default case
        endcase
    end
endmodule
