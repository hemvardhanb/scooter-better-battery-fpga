module scooter_display_controller (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [11:0] adc_raw_volt,
    input  wire [7:0]  speed_mph_x10,
    output reg  [6:0]  soc_percent,
    output reg  [7:0]  range_miles,
    output reg  [31:0] hex_display,
    output reg         low_batt_warn
);

    localparam integer V_MAX = 12'd4200;
    localparam integer V_MIN = 12'd3150;
    localparam integer V_SPAN = V_MAX - V_MIN;
    localparam integer MAX_MILES = 8'd20;

    reg [15:0] filtered_volt;
    reg [15:0] calc_soc;
    reg [15:0] calc_range;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            filtered_volt <= 16'd4200;
        end else begin
            filtered_volt <= ((filtered_volt * 16'd15) + {4'h0, adc_raw_volt}) >> 4;
        end
    end

    always @(*) begin
        if (filtered_volt >= V_MAX) begin
            calc_soc = 16'd100;
        end else if (filtered_volt <= V_MIN) begin
            calc_soc = 16'd0;
        end else begin
            calc_soc = ((filtered_volt - V_MIN) * 16'd100) / V_SPAN;
        end
    end

    always @(*) begin
        calc_range = (calc_soc * MAX_MILES) / 16'd100;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            soc_percent   <= 7'd100;
            range_miles   <= MAX_MILES;
            low_batt_warn <= 1'b0;
            hex_display   <= 32'h0;
        end else begin
            soc_percent   <= calc_soc[6:0];
            range_miles   <= calc_range[7:0];
            low_batt_warn <= (calc_soc <= 16'd15);
            hex_display   <= {8'h0, calc_soc[7:0], 8'h0, calc_range[7:0]};
        end
    end

endmodule
