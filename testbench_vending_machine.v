`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.07.2026 18:19:44
// Design Name: 
// Module Name: testbench_vending_machine
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module testbench_vending_machine();
    reg rst;
    reg clk;
    reg [1:0] select;
    reg [1:0] coin;
    wire error;
    wire product_out;
    wire [7:0] balance;
    wire [7:0] change;
    
vending_machine dut (
    .rst(rst),
    .clk(clk),
    .select(select),
    .coin(coin),
    .error(error),
    .product_out(product_out),
    .balance(balance),
    .change(change)
    );


always #5 clk=~clk;

initial
begin
    // Initialize
    clk = 0;
    rst = 1;
    coin = 2'b11;      // No coin
    select = 2'b00;

    #10 rst = 0;

    //===========================
    // Test Case 1 : Buy Chips (₹10)
    //===========================
    coin = 2'b01;      // Insert ₹10
    #10;
    coin = 2'b11;      // Stop inserting coins
    select = 2'b00;    // Chips
    #20;

    //===========================
    // Test Case 2 : Buy Chocolate (₹15)
    //===========================
    select = 2'b11;
    coin = 2'b01;      // ₹10
    #10;
    coin = 2'b00;      // ₹5
    #10;
    coin = 2'b11;
    select = 2'b01;    // Chocolate
    #20;

    //===========================
    // Test Case 3 : Buy Biscuit (₹20)
    //===========================
    select = 2'b11;
    coin = 2'b01;      // ₹10
    #10;
    coin = 2'b01;      // ₹10
    #10;
    coin = 2'b11;
    select = 2'b10;    // Biscuit
    #20;

    //===========================
    // Test Case 4 : Buy Cold Drink (₹25)
    //===========================
    select = 2'b11;
    coin = 2'b01;      // ₹10
    #10;
    coin = 2'b01;      // ₹10
    #10;
    coin = 2'b00;      // ₹5
    #10;
    coin = 2'b11;
    select = 2'b11;    // Cold Drink
    #20;

    //===========================
    // Test Case 5 : Invalid Coin
    //===========================
    select = 2'b00;
    coin = 2'b10;      // Invalid coin
    #20;

    $finish;
end
endmodule
