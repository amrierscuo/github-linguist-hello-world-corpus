// Parses IDL files with NV5's own parser from the official IDL extension for VS Code.
// The extension lists the codes that do not stop IDL from compiling (TOGGLEABLE_PROBLEM_CODES).
// Those are printed as notices; any other problem fails the check.
import { CancellationToken } from '@idl/cancellation-tokens';
import { Parser } from '@idl/parser';
import { IDL_PROBLEM_CODES, TOGGLEABLE_PROBLEM_CODES } from '@idl/types/problem-codes';
import { readFileSync } from 'fs';

const names = Object.fromEntries(
  Object.entries(IDL_PROBLEM_CODES).map(([name, code]) => [String(code), name]),
);
let failed = false;
for (const file of process.argv.slice(2)) {
  const parsed = Parser(readFileSync(file, 'utf8'), new CancellationToken(), { cleanup: false });
  const problems = [...parsed.parseProblems, ...parsed.postProcessProblems];
  console.log(`${file}: ${parsed.tree.length} top-level node(s), ${problems.length} problem(s)`);
  console.log(`  procedures: ${JSON.stringify(Object.keys(parsed.local.pro))}`);
  for (const p of problems) {
    const notice = TOGGLEABLE_PROBLEM_CODES[p.code] === true;
    if (!notice) failed = true;
    console.log(`  ${notice ? 'notice' : 'ERROR'} ${names[String(p.code)] ?? p.code} at ${JSON.stringify(p.start)}: ${p.info}`);
  }
}
process.exit(failed ? 1 : 0);
