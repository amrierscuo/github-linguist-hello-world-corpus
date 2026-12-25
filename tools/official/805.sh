# #805 ZenScript: CraftTweaker 4.1.20.718 for Minecraft 1.12.2 (MIT), the mod that runs .zs files, from its own Maven repository; Minecraft is not started
. "$(dirname "$0")/lib.sh"
cat > pom.xml <<'E'
<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>c</groupId><artifactId>c</artifactId><version>1</version>
<repositories><repository><id>blamejared</id><url>https://maven.blamejared.com</url></repository></repositories>
<dependencies><dependency><groupId>CraftTweaker2</groupId><artifactId>CraftTweaker2-API</artifactId><version>4.1.20.718</version></dependency></dependencies></project>
E
mvn -q -B dependency:copy-dependencies -DoutputDirectory="$W/lib"; ( cd lib && sha256sum ./*.jar )
# the steps of the mod's own start: open the log, name the scripts folder, run its default loader
cat > Start.java <<'E'
import crafttweaker.*;
import crafttweaker.api.logger.FileLogger;
import crafttweaker.api.network.NetworkSide;
import crafttweaker.runtime.ScriptLoader;
import crafttweaker.runtime.providers.ScriptProviderDirectory;
import java.io.File;
public class Start {
  public static void main(String[] a) {
    CrafttweakerImplementationAPI.logger.addLogger(new FileLogger(new File("crafttweaker.log")));
    CrafttweakerImplementationAPI.setScriptProvider(new ScriptProviderDirectory(new File("scripts")));
    CraftTweakerAPI.tweaker.setNetworkSide(NetworkSide.SIDE_SERVER);
    ScriptLoader loader = CraftTweakerAPI.tweaker.getOrCreateLoader("crafttweaker", "recipeEvent");
    loader.setMainName("crafttweaker");
    CraftTweakerAPI.tweaker.loadScript(false, loader);
  }
}
E
J=$JAVA_HOME_8_X64/bin; "$J/java" -version 2>&1 | sed -n 1p; "$J/javac" -cp 'lib/*' Start.java   # Minecraft 1.12.2 needs Java 8
play() { mkdir -p "$1/scripts"; cp "$2" "$1/scripts/hello.zs"; ( cd "$1" && "$J/java" -cp "$W/lib/*:$W" Start ); cat "$1/crafttweaker.log"; ! grep -q '^ERROR' "$1/crafttweaker.log"; }
sample hello.zs
play good "$D/hello.zs"; same "$(grep Hello, good/crafttweaker.log)" 'INFO: Hello, World!'
echo '---- control 1: the sample as it was before December 25, 2026, with println'
curl -fsSLo former.zs https://raw.githubusercontent.com/amrierscuo/github-linguist-hello-world-corpus/7f268edbcf2fde0891a926589e8d3ae1d2bb404c/examples/%23805%20ZenScript/hello.zs
refused play former former.zs
echo '---- control 2: without the closing bracket'
sed 's/)//' "$D/hello.zs" > broken.zs; refused play broken broken.zs
