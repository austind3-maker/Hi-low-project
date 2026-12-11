module card_deck (
    input clk,
    input rst,
    input swap_en,
    input [5:0] swap_i, // Target index from deck_shuffler
    input [5:0] swap_j, // Random index from deck_shuffler
    input [5:0] card_idx, // Selects which card (0-51) to output
    output [5:0] card_out // Single 6-bit card output for card_decoder
);

    // Internal 52-card storage 
    reg [5:0] deck [0:51];

    // Continuously output the selected card
    assign card_out = (card_idx <= 6'd51) ? deck[card_idx] : 6'd0;

    // Suit Encoding (2 bits)
    parameter [1:0] SUIT_SPADES   = 2'd0,
                     SUIT_HEARTS   = 2'd1,
                     SUIT_CLUBS    = 2'd2,
                     SUIT_DIAMONDS = 2'd3;

    // Rank Encoding (4 bits: 0 = Ace ... 12 = King)
    parameter [3:0] RANK_A  = 4'd0,  RANK_2  = 4'd1,  RANK_3  = 4'd2,
                     RANK_4  = 4'd3,  RANK_5  = 4'd4,  RANK_6  = 4'd5,
                     RANK_7  = 4'd6,  RANK_8  = 4'd7,  RANK_9  = 4'd8,
                     RANK_10 = 4'd9,  RANK_J  = 4'd10, RANK_Q  = 4'd11,
                     RANK_K  = 4'd12;

    // Hard-encoded 52-card deck reset (synthesizes cleanly to 312 FFs)
    always @(posedge clk or negedge rst) begin
        if (rst == 1'b0) begin
            // Spades (0 - 12)
            deck[0]  <= 6'd0;   deck[1]  <= 6'd1;   deck[2]  <= 6'd2;   deck[3]  <= 6'd3;
            deck[4]  <= 6'd4;   deck[5]  <= 6'd5;   deck[6]  <= 6'd6;   deck[7]  <= 6'd7;
            deck[8]  <= 6'd8;   deck[9]  <= 6'd9;   deck[10] <= 6'd10;  deck[11] <= 6'd11;
            deck[12] <= 6'd12;

            // Hearts (13 - 25)
            deck[13] <= 6'd13;  deck[14] <= 6'd14;  deck[15] <= 6'd15;  deck[16] <= 6'd16;
            deck[17] <= 6'd17;  deck[18] <= 6'd18;  deck[19] <= 6'd19;  deck[20] <= 6'd20;
            deck[21] <= 6'd21;  deck[22] <= 6'd22;  deck[23] <= 6'd23;  deck[24] <= 6'd24;
            deck[25] <= 6'd25;

            // Clubs (26 - 38)
            deck[26] <= 6'd26;  deck[27] <= 6'd27;  deck[28] <= 6'd28;  deck[29] <= 6'd29;
            deck[30] <= 6'd30;  deck[31] <= 6'd31;  deck[32] <= 6'd32;  deck[33] <= 6'd33;
            deck[34] <= 6'd34;  deck[35] <= 6'd35;  deck[36] <= 6'd36;  deck[37] <= 6'd37;
            deck[38] <= 6'd38;

            // Diamonds (39 - 51)
            deck[39] <= 6'd39;  deck[40] <= 6'd40;  deck[41] <= 6'd41;  deck[42] <= 6'd42;
            deck[43] <= 6'd43;  deck[44] <= 6'd44;  deck[45] <= 6'd45;  deck[46] <= 6'd46;
            deck[47] <= 6'd47;  deck[48] <= 6'd48;  deck[49] <= 6'd49;  deck[50] <= 6'd50;
            deck[51] <= 6'd51;
        end else if (swap_en) begin
        // Add Fisher-Yates swap logic here on clock edges
        deck[swap_i] <= deck[swap_j];
        deck[swap_j] <= deck[swap_i];
        end
    end
endmodule
