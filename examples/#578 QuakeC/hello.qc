// One second after a player enters the game, the greeting appears at the top of the screen.

entity(entity from, .string field, string value) find = #18;
void(string file) precache_model = #20;
void(entity client, string text) sprint = #24;

void() SayHello =
{
    sprint(self, "Hello, World!\n");
};

void() PutClientInServer =
{
    local entity start;

    start = find(world, classname, "info_player_start");
    self.origin = start.origin;
    self.angles = start.angles;
    self.view_ofs = '0 0 22';
    self.health = 100;

    // The engine clears the player's messages right after this function, so the greeting waits.
    self.think = SayHello;
    self.nextthink = time + 1;
};

// The engine calls these for the map and for its start position.
void() worldspawn = { precache_model("progs/player.mdl"); };
void() info_player_start = { };

// The engine needs these functions too, but the greeting does not.
void() main = { };
void() StartFrame = { };
void() PlayerPreThink = { };
void() PlayerPostThink = { };
void() ClientKill = { };
void() ClientConnect = { };
void() ClientDisconnect = { };
void() SetNewParms = { };
void() SetChangeParms = { };
