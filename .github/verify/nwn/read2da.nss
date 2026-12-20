// Reads the two cells of hello.2da through the game's own 2DA loader.
void main()
{
    PrintString("2DA: [" + Get2DAString("hello", "GREETING", 0) + " " + Get2DAString("hello", "TARGET", 0) + "]");
}
