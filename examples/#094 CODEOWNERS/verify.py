from pathlib import Path
from codeowners import CodeOwners
import importlib.metadata
owners = CodeOwners(Path('CODEOWNERS').read_text(encoding='utf-8'))
matched = owners.of('hello.txt')
assert matched == [('USERNAME', '@amrierscuo')], matched
assert owners.of('other.txt') == []
print(f'codeowners {importlib.metadata.version("codeowners")}: local path match PASS: {matched}')
