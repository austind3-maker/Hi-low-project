wire [5:0] selected_card;
wire [1:0] suit;
wire [3:0] rank;

card_deck u_deck (
    .clk      (clk),
    .rst_n    (rst_n),
    .card_idx (card_idx),      // Driven by your game/deal counter
    .card_out (selected_card)
);

card_decoder u_decoder (
    .card_id  (selected_card),
    .suit     (suit),
    .rank     (rank)
);