module counter (
    input  logic       clk,
    input  logic       areset,
    input  logic       neg,
    output logic [7:0] bus,
    output logic [7:0] regA
);
    localparam logic [7:0] regB = 8'd1;

    assign bus = neg ? (regA - regB) : (regA + regB);

    always_ff @(posedge clk or posedge areset) begin
        if (areset)
            regA <= '0;
        else
            regA <= bus;
    end
endmodule