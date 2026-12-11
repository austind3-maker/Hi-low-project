module top_module_test(
    input CLOCK_50,
    input [3:0] KEY, // [0]=Rst, [1]=Start, [2]=Hi, [3]=Lo
    output [3:0] disp_rank, // Current card rank (0=Ace .. 12=King)
    output [1:0] disp_suit, // Current card suit (0..3)
    output [5:0] disp_score, // Current score (0..51)
    output led_shuffle, // High when deck is shuffled/ready
    output led_game_over, // High when game ends
    output led_game_win // High if player clears the deck
);

    wire clk;
    assign clk = CLOCK_50;

    wire rst;
    assign rst = KEY[0];

    wire start;
    assign start = KEY[1];

    wire hi;
    assign hi = KEY[2];

    wire lo;
    assign lo = KEY[3];

    reg [2:0] btn_start_sync;
    reg [2:0] btn_higher_sync;
    reg [2:0] btn_lower_sync;


    always @(posedge clk or negedge rst) begin
        if (rst == 1'b0) begin
            btn_start_sync  <= 3'b111;
            btn_higher_sync <= 3'b111;
            btn_lower_sync  <= 3'b111;
        end else begin
            btn_start_sync  <= {btn_start_sync[1:0],  start};
            btn_higher_sync <= {btn_higher_sync[1:0], hi};
            btn_lower_sync  <= {btn_lower_sync[1:0],  lo};
        end
    end

    wire start_pulse = (btn_start_sync[2:1] == 2'b10);
    wire higher_pulse = (btn_higher_sync[2:1] == 2'b10);
    wire lower_pulse = (btn_lower_sync[2:1] == 2'b10);

    wire start_shuffle;
    wire shuffle_done;
    wire swap_en;
    wire [5:0] swap_i;
    wire [5:0] swap_j;
    wire [5:0] card_idx;
    wire [5:0] selected_card;
    wire [1:0] live_suit;
    wire [3:0] live_rank;

    // Fisher-Yates Shuffler 

    deck_shuffler u_shuffler (
        .clk(clk),       
        .rst(rst),
        .start_shuffle(start_shuffle),
        .swap_en(swap_en),
        .swap_i(swap_i),
        .swap_j(swap_j),
        .shuffle_done(shuffle_done)
    );

    // 52-Card Register
    card_deck u_deck (
        .clk(clk),
        .rst(rst),
        .swap_en(swap_en),
        .swap_i(swap_i),
        .swap_j(swap_j),
        .card_idx(card_idx),
        .card_out(selected_card)
    );

    // Card ID -> Suit & Rank Decoder
    card_decoder u_decoder (
        .card_id  (selected_card),
        .suit     (live_suit),
        .rank     (live_rank)
    );


    // Game FSM
    hi_low_game_fsm u_game (
        .clk (clk),
        .rst (rst),
        .btn_start (start_pulse),
        .btn_higher (higher_pulse),
        .btn_lower (lower_pulse),
        .shuffle_done (shuffle_done),
        .live_rank (live_rank),
        .live_suit (live_suit),
        .start_shuffle (start_shuffle),
        .card_idx (card_idx),
        .curr_rank (disp_rank),
        .curr_suit (disp_suit),
        .score (disp_score),
        .game_over (led_game_over),
        .game_win (led_game_win)
    );

    assign led_shuffle = shuffle_done;

endmodule
