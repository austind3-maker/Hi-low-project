
module deck_shuffler (
    input  clk,
    input rst_n, // KEY[0]
    input shuffle_btn, // KEY[1]
    output reg swap_en,
    output reg [5:0] swap_i // Target index (51 down to 1)
    output reg [5:0] swap_j // Random index (0= swap_j <= swap_i)
    output reg shuffle_done // High when deck is shuffled and ready
);
    

endmodule