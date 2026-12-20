"""Build a one-area Neverwinter Nights module whose OnModuleLoad event runs one script.

usage: build_module.py <server folder> <script.nss> <out.mod> [table.2da]
Uses the official script compiler bundled with nwn.py and nwscript.nss from the server's own data.
"""
import io
import sys
from pathlib import Path

from nwn import erf, gff, key
from nwn.nwscript.comp import Compiler
from nwn.types import GenderedLanguage

B, W, D, I, F, S, R = gff.Byte, gff.Word, gff.Dword, gff.Int, gff.Float, gff.CExoString, gff.ResRef
server, script, target = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
table = Path(sys.argv[4]) if len(sys.argv) > 4 else None
base = key.Reader(server / "data" / "nwn_base.key")


def resolve(name):
    if name.lower() == script.name.lower():
        return script.read_bytes()
    return base[name] if name in base else None


def text(value):
    return gff.CExoLocString(D(0xFFFFFFFF), {GenderedLanguage.from_id(0): value})


def pack(root, magic):
    out = io.BytesIO()
    gff.write(out, root, magic)
    return out.getvalue()


code, _ = Compiler(resolve).compile(script.name)
print(f"{script.name}: {len(code)} bytes of bytecode")

events = ["Heartbeat", "ModLoad", "ModStart", "ClientEntr", "ClientLeav", "ActvtItem", "AcquirItem", "UsrDefined",
          "UnAqreItem", "PlrDeath", "PlrDying", "PlrEqItm", "PlrLvlUp", "SpawnBtnDn", "PlrRest", "PlrUnEqItm",
          "CutsnAbort", "PlrChat"]
ifo = gff.Struct(
    0xFFFFFFFF, Mod_ID=gff.VOID(bytes(16)), Mod_MinGameVer=S("1.69"), Mod_Creator_ID=I(2), Mod_Version=D(3),
    Expansion_Pack=W(0), Mod_Name=text("corpus"), Mod_Tag=S("MODULE"), Mod_Description=text(""), Mod_IsSaveGame=B(0),
    Mod_CustomTlk=S(""), Mod_Entry_Area=R("area001"), Mod_Entry_X=F(5), Mod_Entry_Y=F(5), Mod_Entry_Z=F(0),
    Mod_Entry_Dir_X=F(0), Mod_Entry_Dir_Y=F(1), Mod_Expan_List=gff.List(), Mod_DawnHour=B(6), Mod_DuskHour=B(18),
    Mod_MinPerHour=B(2), Mod_StartMonth=B(6), Mod_StartDay=B(1), Mod_StartHour=B(13), Mod_StartYear=D(1372),
    Mod_XPScale=B(10), Mod_StartMovie=R(""), Mod_CutSceneList=gff.List(), Mod_GVar_List=gff.List(),
    Mod_HakList=gff.List(), Mod_CacheNSSList=gff.List(),
    Mod_Area_list=gff.List([gff.Struct(6, Area_Name=R("area001"))]),
    **{"Mod_On" + e: R(script.stem if e == "ModLoad" else "") for e in events})
tile = dict(Tile_ID=I(107), Tile_Orientation=I(2), Tile_Height=I(0), Tile_MainLight1=B(0), Tile_MainLight2=B(0),
            Tile_SrcLight1=B(0), Tile_SrcLight2=B(0), Tile_AnimLoop1=B(0), Tile_AnimLoop2=B(0), Tile_AnimLoop3=B(0))
are = gff.Struct(
    0xFFFFFFFF, ID=I(-1), Creator_ID=I(-1), Version=D(1), Tag=S("area001"), Name=text("area001"), ResRef=R("area001"),
    Comments=S(""), Expansion_List=gff.List(), Flags=D(1), ModSpotCheck=I(0), ModListenCheck=I(0), MoonAmbientColor=D(0),
    MoonDiffuseColor=D(0), MoonFogAmount=B(0), MoonFogColor=D(0), MoonShadows=B(0), SunAmbientColor=D(0),
    SunDiffuseColor=D(0), SunFogAmount=B(0), SunFogColor=D(0), SunShadows=B(0), IsNight=B(0), LightingScheme=B(0),
    ShadowOpacity=B(0), FogClipDist=F(45), SkyBox=B(0), DayNightCycle=B(0), ChanceRain=I(0), ChanceSnow=I(0),
    ChanceLightning=I(0), WindPower=I(0), LoadScreenID=W(0), PlayerVsPlayer=B(3), NoRest=B(0), Width=I(2), Height=I(2),
    OnEnter=R(""), OnExit=R(""), OnHeartbeat=R(""), OnUserDefined=R(""), Tileset=R("tin01"),
    Tile_List=gff.List([gff.Struct(1, **tile) for _ in range(4)]))
lists = ["Creature List", "Door List", "Encounter List", "List", "SoundList", "StoreList", "TriggerList",
         "WaypointList", "Placeable List"]
props = dict(AmbientSndDay=I(0), AmbientSndDayVol=I(0), AmbientSndNight=I(0), AmbientSndNitVol=I(0), EnvAudio=I(0),
             MusicBattle=I(0), MusicDay=I(0), MusicNight=I(0), MusicDelay=I(0))
git = gff.Struct(0xFFFFFFFF, AreaProperties=gff.Struct(100, **props), **{n: gff.List() for n in lists})

with open(target, "wb") as file, erf.Writer(file, b"MOD ") as mod:
    mod.add_file_data("module.ifo", pack(ifo, b"IFO "))
    mod.add_file_data("area001.are", pack(are, b"ARE "))
    mod.add_file_data("area001.git", pack(git, b"GIT "))
    mod.add_file_data(script.stem + ".ncs", code)
    if table:
        mod.add_file_data("hello.2da", table.read_bytes())
print(f"{target.name}: {target.stat().st_size} bytes")
