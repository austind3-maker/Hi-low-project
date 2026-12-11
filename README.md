# High-Low Card Game (DE1-SoC)

A High-Low card game implemented in Verilog for the Terasic DE1-SoC FPGA board (no betting, unfortunately). The goal is to guess whether the next card drawn from a 52-card deck will be higher or lower than the current card displayed on the VGA monitor.


## Game Rules
* **Deck:** Standard 52-card shuffled deck (no jokers).
* **Ace value:** Ace = 1 (lowest card).
* **Ties:** Equal card values do not count for or against the player.
* **Game over:** An incorrect guess ends the round.

## Prerequisites
* Terasic DE1-SoC board (with power supply and USB-Blaster cable)
* VGA monitor and VGA cable
* Intel Quartus Prime Lite (v23.1)
* Computer

## Setup and Installation
1. Download and extract `Hi-low-project-main.zip`.
2. Connect the DE1-SoC to your computer via the USB-Blaster port, connect the VGA monitor, and power on the board.
3. Open Quartus Prime Lite and load the `hi_lo_main.qpf` project file.
4. Compile the project using the **Start Compilation** button (blue play icon) in the toolbar.
5. Once compilation succeeds, open the **Programmer** tool (blue diamond icon) in the toolbar.
6. Click **Start** on the left side of the Programmer window to flash the design onto the board.
7. Set your monitor input to VGA and play.

## Controls

| Button | Action |
| :--- | :--- |
| **KEY 0** | Reset (start a new round after a loss) |
| **KEY 1** | Guess **Low** (next card is lower than current) |
| **KEY 2** | Guess **High** (next card is higher than current) |
