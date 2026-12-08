`timescale 1ns / 1ps

module uart_tb();

reg clk, rst, tx_start;
reg [7:0] tx_data;
wire [7:0] rx_data;
wire tx, rx_valid, tx_ready;

uart uart1(
    .clk(clk), .rst(rst), .rx(tx),
    .tx_data(tx_data), .tx_start(tx_start),
    .tx(tx), .rx_data(rx_data),
    .rx_valid(rx_valid), .tx_ready(tx_ready)
);

initial begin
    clk = 0;
    rst = 1;
    tx_start = 0;
    tx_data = 8'hA5;
    #20;
    rst = 0;
    #10;
    tx_start = 1;
    #10;
    tx_start = 0;
    #100000;
    $finish;
end

always begin
    #5;
    clk = ~clk;
end

endmodule
