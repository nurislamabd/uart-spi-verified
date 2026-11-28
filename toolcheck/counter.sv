// Toolchain check only: a 4-bit counter with enable and wrap flag.
// Not part of the project RTL. If `make toolcheck` passes, cocotb,
// your simulator and SymbiYosys are all installed correctly.
module counter #(
    parameter int WIDTH = 4
) (
    input  logic             clk,
    input  logic             rst,   // synchronous, active high
    input  logic             en,
    output logic [WIDTH-1:0] count,
    output logic             wrap   // pulses when count rolls over to 0
);

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
            wrap  <= 1'b0;
        end else if (en) begin
            count <= count + 1'b1;
            wrap  <= (count == {WIDTH{1'b1}});
        end else begin
            wrap  <= 1'b0;
        end
    end

`ifdef FORMAL
    // Formal: wrap may only be high when count is 0.
    logic past_valid = 1'b0;
    always_ff @(posedge clk) past_valid <= 1'b1;

    initial assume (rst);

    always_ff @(posedge clk) begin
        if (past_valid && !$past(rst)) begin
            if (wrap) assert (count == '0);
            if (!$past(en)) assert (count == $past(count));
        end
    end
`endif

endmodule
