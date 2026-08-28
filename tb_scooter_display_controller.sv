`timescale 1ns / 1ps

module tb_scooter_display_controller;

    reg        clk;
    reg        rst_n;
    reg [11:0] adc_raw_volt;
    reg [7:0]  speed_mph_x10;
    
    wire [6:0]  soc_percent;
    wire [7:0]  range_miles;
    wire [31:0] hex_display;
    wire        low_batt_warn;

    scooter_display_controller uut (
        .clk(clk),
        .rst_n(rst_n),
        .adc_raw_volt(adc_raw_volt),
        .speed_mph_x10(speed_mph_x10),
        .soc_percent(soc_percent),
        .range_miles(range_miles),
        .hex_display(hex_display),
        .low_batt_warn(low_batt_warn)
    );

    always #10 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        adc_raw_volt = 12'd4200;
        speed_mph_x10 = 8'd0;

        #100;
        rst_n = 1;
        
        #200;
        adc_raw_volt = 12'd3675;
        
        #500;
        adc_raw_volt = 12'd3400;

        #500;
        adc_raw_volt = 12'd3500;

        #500;
        adc_raw_volt = 12'd3200;

        #500;
        $finish;
    end

    initial begin
        $monitor("Time=%0t ns | Voltage_Raw=%d mV | SOC=%0d%% | Range=%0d Miles | LowBatt=%b",
                 $time, adc_raw_volt, soc_percent, range_miles, low_batt_warn);
    end

endmodule
