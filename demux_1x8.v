module demux_1x8 (
    input wire [2:0] sel,
    input wire in,
    output reg [7:0] out
);
    always @(*) begin
        out = 8'b00000000; // Default output
        case (sel)
            3'b000: out[0] = in; // Route to output 0
            3'b001: out[1] = in; // Route to output 1
            3'b010: out[2] = in; // Route to output 2
            3'b011: out[3] = in; // Route to output 3
            3'b100: out[4] = in; // Route to output 4
            3'b101: out[5] = in; // Route to output 5
            3'b110: out[6] = in; // Route to output 6
            3'b111: out[7] = in; // Route to output 7
            default: out = 8'b00000000; // Default case
        endcase
    end
endmodule
