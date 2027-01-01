`timescale 1ns / 1ps

module vending_machine(
    input rst,
    input clk,
    input [1:0] select,
    input [1:0] coin,
    output reg error,
    output reg product_out,
    output reg [7:0] balance,
    output reg [7:0] change
);

//-------------------------------
// Product Selection
//-------------------------------
parameter chips      = 2'b00;
parameter chocolate  = 2'b01;
parameter biscuit    = 2'b10;
parameter cold_drink = 2'b11;

//-------------------------------
// Product Prices
//-------------------------------
parameter PRICE_A = 8'd10;
parameter PRICE_B = 8'd15;
parameter PRICE_C = 8'd20;
parameter PRICE_D = 8'd25;

//-------------------------------
// Coin Encoding
//-------------------------------
parameter COIN_5  = 2'b00;
parameter COIN_10 = 2'b01;

//-------------------------------
// FSM States
//-------------------------------
parameter s0 = 3'd0;   // ₹0
parameter s1 = 3'd1;   // ₹5
parameter s2 = 3'd2;   // ₹10
parameter s3 = 3'd3;   // ₹15
parameter s4 = 3'd4;   // ₹20
parameter s5 = 3'd5;   // ₹25

reg [2:0] c_s, n_s;

//-------------------------------
// State Register
//-------------------------------
always @(posedge clk or posedge rst)
begin
    if(rst)
        c_s <= s0;
    else
        c_s <= n_s;
end

//-------------------------------
// Balance Decoder
//-------------------------------
always @(*)
begin
    case(c_s)
        s0: balance = 0;
        s1: balance = 5;
        s2: balance = 10;
        s3: balance = 15;
        s4: balance = 20;
        s5: balance = 25;
        default: balance = 0;
    endcase
end

//-------------------------------
// Next State Logic
//-------------------------------
always @(*)
begin

    n_s = c_s;
    product_out = 0;
    change = 0;
    error = 0;

    case(c_s)

    //-------------------------
    // ₹0
    //-------------------------
    s0:
    begin
        if(coin == COIN_5)
            n_s = s1;
        else if(coin == COIN_10)
            n_s = s2;
        else
            error = 1;
    end

    //-------------------------
    // ₹5
    //-------------------------
    s1:
    begin
        if(coin == COIN_5)
            n_s = s2;
        else if(coin == COIN_10)
            n_s = s3;
        else
            error = 1;
    end

    //-------------------------
    // ₹10
    //-------------------------
    s2:
    begin
        case(select)

            chips:
            begin
                product_out = 1;
                change = balance - PRICE_A;
                n_s = s0;
            end

            default:
            begin
                if(coin == COIN_5)
                    n_s = s3;
                else if(coin == COIN_10)
                    n_s = s4;
                else
                    error = 1;
            end

        endcase
    end

    //-------------------------
    // ₹15
    //-------------------------
    s3:
    begin
        case(select)

            chips:
            begin
                product_out = 1;
                change = balance - PRICE_A;
                n_s = s0;
            end

            chocolate:
            begin
                product_out = 1;
                change = balance - PRICE_B;
                n_s = s0;
            end

            default:
            begin
                if(coin == COIN_5)
                    n_s = s4;
                else if(coin == COIN_10)
                    n_s = s5;
                else
                    error = 1;
            end

        endcase
    end

    //-------------------------
    // ₹20
    //-------------------------
    s4:
    begin
        case(select)

            chips:
            begin
                product_out = 1;
                change = balance - PRICE_A;
                n_s = s0;
            end

            chocolate:
            begin
                product_out = 1;
                change = balance - PRICE_B;
                n_s = s0;
            end

            biscuit:
            begin
                product_out = 1;
                change = balance - PRICE_C;
                n_s = s0;
            end

            default:
            begin
                if(coin == COIN_5)
                    n_s = s5;
                else
                    error = 1;
            end

        endcase
    end

    //-------------------------
    // ₹25
    //-------------------------
    s5:
    begin
        case(select)

            chips:
            begin
                product_out = 1;
                change = balance - PRICE_A;
                n_s = s0;
            end

            chocolate:
            begin
                product_out = 1;
                change = balance - PRICE_B;
                n_s = s0;
            end

            biscuit:
            begin
                product_out = 1;
                change = balance - PRICE_C;
                n_s = s0;
            end

            cold_drink:
            begin
                product_out = 1;
                change = balance - PRICE_D;
                n_s = s0;
            end

            default:
                error = 1;

        endcase
    end

    default:
        n_s = s0;

    endcase

end

endmodule