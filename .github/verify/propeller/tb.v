// Wraps Parallax's unmodified "dig" core (Propeller 1 Design) and loads its two ROM images.
module tb (
    input         nres, clk_cog, clk_pll,
    input  [31:0] pin_in,
    output [31:0] pin_out, pin_dir,
    output  [7:0] cfg, cog_led
);
    dig core (.nres(nres), .cfg(cfg), .clk_cog(clk_cog), .clk_pll(clk_pll),
              .pin_in(pin_in), .pin_out(pin_out), .pin_dir(pin_dir), .cog_led(cog_led));
    initial begin
        $readmemh("rom_low.mem",  core.hub_.hub_mem_.rom_low);
        $readmemh("rom_high.mem", core.hub_.hub_mem_.rom_high);
    end
endmodule
