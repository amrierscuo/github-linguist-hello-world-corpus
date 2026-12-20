// Board around the Propeller 1 core: clock, reset, pull-ups and a 24LC256 boot EEPROM (SCL P28, SDA P29).
// usage: sim <eeprom image> harness|alone
#include "Vtb.h"
#include "verilated.h"
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>

static uint8_t rom[32768];

struct Eeprom {
    bool scl = true, sda = true, drive0 = false, selected = false, reading = false, master_ack = false;
    int bit = -1, count = 0;
    unsigned shift = 0, addr = 0;
    unsigned long bytes = 0;
    void step(bool c, bool d) {
        if (scl && c && sda && !d) { bit = 0; count = 0; shift = 0; selected = true; reading = false; drive0 = false; }  // start
        else if (scl && c && !sda && d) { bit = -1; selected = false; drive0 = false; }                                  // stop
        else if (!scl && c && bit >= 0 && selected) {                                                                    // rising clock
            if (bit < 8 && !reading) shift = (shift << 1 | d) & 0xFF;
            if (bit == 8 && reading) master_ack = !d;
            bit++;
        } else if (scl && !c && bit >= 0 && selected) {                                                                  // falling clock
            if (bit == 8 && !reading) {
                drive0 = true;
                if (count == 0) { if ((shift & 0xF0) != 0xA0) { selected = false; drive0 = false; } }
                else if (count == 1) addr = (addr & 0xFF) | shift << 8;
                else if (count == 2) addr = (addr & 0xFF00) | shift;
            } else if (bit == 8) drive0 = false;
            else if (bit == 9) {
                bit = 0; drive0 = false;
                if (!reading && count == 0 && (shift & 1)) { reading = true; master_ack = true; }
                else if (reading && !master_ack) selected = false;
                count++;
                if (reading && selected) { shift = rom[addr & 0x7FFF]; addr++; bytes++; drive0 = !(shift & 0x80); }
            } else if (reading) drive0 = !(shift >> (7 - bit) & 1);
        }
        scl = c; sda = d;
    }
};

int main(int argc, char** argv) {
    if (argc != 3) return 2;
    FILE* f = fopen(argv[1], "rb");
    if (!f || fread(rom, 1, sizeof rom, f) != sizeof rom) { puts("cannot read a 32768-byte image"); return 2; }
    fclose(f);
    const bool alone = !strcmp(argv[2], "alone");
    Vtb top;
    Eeprom ee;
    std::string text;
    bool strobe = false, done = false;
    uint64_t cycle = 0, idle = 0;
    top.nres = 0; top.clk_cog = 0; top.clk_pll = 0; top.pin_in = 0;
    for (; cycle < 200000000ull; cycle++) {
        const uint32_t dir = top.pin_dir, out = top.pin_out;
        const bool scl = dir >> 28 & 1 ? out >> 28 & 1 : true;
        const bool sda = (dir >> 29 & 1 ? out >> 29 & 1 : true) && !ee.drive0;
        ee.step(scl, sda);
        const bool line = (dir >> 29 & 1 ? out >> 29 & 1 : true) && !ee.drive0;
        // Undriven pins read 0: P31 low tells the ROM booter that no host is connected.
        top.pin_in = (out & dir & ~(3u << 28)) | (uint32_t)scl << 28 | (uint32_t)line << 29;
        top.nres = cycle > 16 && !(top.cfg >> 7);
        top.clk_cog = 1; top.clk_pll = 1; top.eval();
        top.clk_pll = 0; top.eval();
        top.clk_cog = 0; top.clk_pll = 1; top.eval();
        top.clk_pll = 0; top.eval();
        const bool loaded = ee.bytes >= 32768;
        if (!loaded) continue;
        const uint32_t pins = top.pin_out & top.pin_dir;
        if (!alone) {
            const bool s = pins >> 8 & 1;
            if (s && !strobe && (pins & 0xFF)) text += (char)(pins & 0xFF);
            strobe = s;
            if (pins >> 9 & 1) { done = true; break; }
        }
        idle = top.cog_led ? 0 : idle + 1;
        if (idle > 100000) { done = alone; break; }
    }
    printf("clock cycles: %llu\nEEPROM bytes read by the ROM booter: %lu\nrunning cogs at the end: 0x%02x\n",
           (unsigned long long)cycle, ee.bytes, top.cog_led);
    if (!alone) printf("string returned by main: [%s] (%zu bytes)\n", text.c_str(), text.size());
    else printf("main returned and cog 0 stopped: %s\n", done ? "yes" : "no");
    return done && (alone || text == "Hello, World!") ? 0 : 1;
}
