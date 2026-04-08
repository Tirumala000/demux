module demux_1x2 (
    input wire sel,
    input wire in,
    output reg [1:0] out
);
    always @(*) begin
        out = 2'b00; // Default output
        case (sel)
            1'b0: out[0] = in; // Route to output 0
            1'b1: out[1] = in; // Route to output 1
            default: out = 2'b00; // Default case
        endcase
    end 
endmodule
