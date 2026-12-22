// Parses one ABL file with proparse, the ABL parser in Progress's CABL project.
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.prorefactor.core.schema.Schema;
import org.prorefactor.refactor.RefactorSession;
import org.prorefactor.refactor.settings.ProparseSettings;
import org.prorefactor.treeparser.ParseUnit;

public class Check {
  public static void main(String[] args) throws Exception {
    String code = Files.readString(Path.of(args[0]));
    RefactorSession session = new RefactorSession(new ProparseSettings("."), new Schema(), StandardCharsets.UTF_8);
    ParseUnit unit = new ParseUnit(code, args[0], session, StandardCharsets.UTF_8);
    try {
      unit.treeParser01();
    } catch (RuntimeException caught) {
      System.out.println("rejected: " + caught.getClass().getSimpleName() + ": " + caught.getMessage());
      System.exit(1);
    }
    if (unit.hasSyntaxError() || unit.getTopNode() == null) {
      System.out.println("rejected: syntax error");
      System.exit(1);
    }
    System.out.println("accepted, " + unit.getNumTokens() + " tokens");
    System.out.println(unit.getTopNode().allLeadingHiddenText() + unit.getTopNode().toStringFulltext());
  }
}
