module fsm_moore(
    input wire clk, input wire reset, input wire ce,          
    input wire w, output reg y, output wire [1:0] state_display 
);
    parameter S0=2'b00, S1=2'b01, S2=2'b10, S3=2'b11;
    reg [1:0] curr, next;
    assign state_display = curr;

    always @(posedge clk or posedge reset) begin
        if (reset) curr <= S0; 
        else if (ce) curr <= next;
    end

    always @(*) begin
        next = curr; y = 1'b0; 
        case (curr)
            S0: begin next = (w) ? S1 : S0; y = 1'b0; end 
            S1: begin next = (w) ? S2 : S0; y = 1'b0; end 
            S2: begin next = (w) ? S3 : S1; y = 1'b1; end 
            S3: begin next = (w) ? S3 : S2; y = 1'b1; end 
            default: next = S0;
        endcase
    end
endmodule