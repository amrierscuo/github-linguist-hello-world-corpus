# #230 GEDCOM: gedcom5-java by FamilySearch, the owner of the format (Apache-2.0)
. "$(dirname "$0")/lib.sh"
cat > pom.xml <<'E'
<project xmlns="http://maven.apache.org/POM/4.0.0"><modelVersion>4.0.0</modelVersion><groupId>c</groupId><artifactId>c</artifactId><version>1</version>
<dependencies><dependency><groupId>org.familysearch.gedcom</groupId><artifactId>gedcom</artifactId><version>1.14.0</version></dependency></dependencies></project>
E
mvn -q -B dependency:copy-dependencies -DoutputDirectory=lib; ls lib
cat > Check.java <<'E'
import org.folg.gedcom.model.*;
import org.folg.gedcom.parser.ModelParser;
public class Check {
  public static void main(String[] a) throws Exception {
    Gedcom g = new ModelParser().parseGedcom(new java.io.File(a[0]));
    Header h = g.getHeader();
    System.out.println("GEDCOM " + h.getGedcomVersion().getVersion() + ", " + h.getGedcomVersion().getForm());
    for (Note n : g.getNotes()) System.out.println("note " + n.getId() + ": " + n.getValue());
  }
}
E
java -version 2>&1 | sed -n 1p
sample hello.ged
cp "$D/hello.ged" hello.ged   # the parser takes the path as a URL, so it gets a copy with a plain path
cmp hello.ged "$D/hello.ged"; java -cp 'lib/*' Check.java hello.ged | tee out.txt
same "$(cat out.txt)" "$(printf 'GEDCOM 5.5.1, LINEAGE-LINKED\nnote N1: Hello, World!')"
echo 'the control is a copy whose note record has no level number:'
sed 's/^0 @N1@/@N1@/' "$D/hello.ged" > bad.ged; java -cp 'lib/*' Check.java bad.ged > c.txt 2>&1 || true; cat c.txt; if grep -q 'note N1: Hello, World!' c.txt; then echo 'CONTROL ACCEPTED'; exit 1; else echo 'PASS: no such note in the broken copy'; fi
