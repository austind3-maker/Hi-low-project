module card_decoder (
    input   [5:0] card_id, // 0 to 51
    output reg  [1:0] suit,    // 0=Spades, 1=Hearts, 2=Clubs, 3=Diamonds
    output reg  [3:0] rank     // 0=Ace ... 12=King
);

    always @(*) begin
        if (card_id < 6'd13) begin
            suit = 2'd0;                 // Spades
            rank = card_id[3:0];
        end else if (card_id < 6'd26) begin
            suit = 2'd1;                 // Hearts
            rank = card_id - 6'd13;
        end else if (card_id < 6'd39) begin
            suit = 2'd2;                 // Clubs
            rank = card_id - 6'd26;
        end else begin
            suit = 2'd3;                 // Diamonds
            rank = card_id - 6'd39;
        end
    end

endmodule