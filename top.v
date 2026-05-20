module top(
    input wire clk_100MHz, input wire sw0, input wire btnd, input wire btnc,        
    output wire led_y, 
    output wire led_red, output wire led_green, output wire led_blue,
    output wire [6:0] seg, output wire [7:0] an
);
    wire rst_l, y, ce_manual; wire [1:0] st;
    debouncer db_r (.clk(clk_100MHz), .btn_in(btnd), .btn_pulse(), .btn_level(rst_l));
    debouncer db_c (.clk(clk_100MHz), .btn_in(btnc), .btn_pulse(ce_manual), .btn_level());
    
    fsm_moore fsm (
        .clk(clk_100MHz), .reset(rst_l), .ce(ce_manual), 
        .w(sw0), .y(y), .state_display(st)
    );
    display disp (.clk(clk_100MHz), .w_in(sw0), .y_out(y), .state(st), .seg(seg), .an(an));
    
    assign led_y = y; 

    // Logika Pintar RGB LED
    assign led_red   = (st == 2'b10) || (st == 2'b11); // Merah nyala di State 2 & 3
    assign led_green = (st == 2'b10);                  // Hijau nyala di State 2 (Jadi Kuning)
    assign led_blue  = 1'b0;                           
endmodule