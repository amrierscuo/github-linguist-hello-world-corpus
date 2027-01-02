# GitHub Linguist Hello World Corpus

[Open Linguist Dex](https://amrierscuo.github.io/github-linguist-hello-world-corpus/) · [Pictures](https://amrierscuo.github.io/github-linguist-hello-world-corpus/#screenshots) · [Ranks](docs/RANKS.md)

[![The number 100% made of the 836 emblems of the Dex, one for each entry, in the order of their numbers. Below: 836 of 836, every entry of GitHub Linguist has its Hello World.](docs/images/complete-100.png)](docs/images/complete-100.png)

**The collection is complete: 836 of 836, 100%.** There is one Hello World for each entry of [GitHub Linguist](https://github.com/github-linguist/linguist), the list that GitHub uses to recognize languages. Each sample has a **reliability** rank that says how strong its check is: a low rank can still rise, but no entry is missing. The Dex shows them all, with search, colors, pictures and filters.

## Two categories

| Category | Entries | What is in it |
| --- | ---: | --- |
| Counted by GitHub | 578 | Names that GitHub shows in the language statistics of a repository |
| Not counted | 258 | 184 data formats, 18 prose formats, and 56 languages that Linguist counts under another name, as Bison under Yacc |

In the Dex the first are white stamps and the others are stamps on brown paper. Two lines of `languages.yml` decide: `type` and `group`.

![Oz, YAML and Bison in languages.yml with their line numbers, next to the same search in the Dex. GitHub counts Oz. It does not count YAML, which is data, and counts Bison as Yacc.](docs/images/dex-two-categories.png)

## Ranks

The rank measures the **reliability** of each sample.

<!-- ranks:start -->
**836 / 836** entries have a sample and a rank. **831** have a valid check, from S to E. The other 5 are at F.

| Rank | What it means | Counted | Not counted | Total |
| :---: | --- | ---: | ---: | ---: |
| <img src="docs/images/ranks/S-turn.webp" width="48" height="48" alt="S"> | Everything in A, and a picture of the result, a public run that can be repeated, and a broken copy that was refused | 5 | 3 | 8 |
| <img src="docs/images/ranks/A-turn.webp" width="48" height="48" alt="A"> | The original, reference or an established program ran or read the sample, and the result was seen | 519 | 234 | 753 |
| <img src="docs/images/ranks/B-turn.webp" width="48" height="48" alt="B"> | The original program, but a partial check: outside its real environment, or only compiled or parsed | 15 | 1 | 16 |
| <img src="docs/images/ranks/C-turn.webp" width="48" height="48" alt="C"> | A compatible replacement, a fork or a continuation of the original program, and the result was seen | 17 | 3 | 20 |
| <img src="docs/images/ranks/D-turn.webp" width="48" height="48" alt="D"> | An independent program by someone else, and the result was seen | 13 | 13 | 26 |
| <img src="docs/images/ranks/E-turn.webp" width="48" height="48" alt="E"> | An independent program by someone else only compiled or read the sample | 7 | 1 | 8 |
| <img src="docs/images/ranks/F-turn.webp" width="48" height="48" alt="F"> | No valid check | 2 | 3 | 5 |
| | **All** | **578** | **258** | **836** |
<!-- ranks:end -->

The [rank page](docs/RANKS.md) gives the rules, the reason for each rank and what would raise it. For some entries [help is wanted](docs/HELP_WANTED.md).

## How to read an entry

Each language is a block of lines in [`languages.yml`](reference/languages.yml). The picture explains every line of [ASP.NET](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L185-L202) and says what the project does with it.

![The 18 lines of ASP.NET in languages.yml with their line numbers. A comment next to each line says what it means and how this project uses it.](docs/images/linguist-entry.png)

<details>
<summary>Other cases: a group, a file name, a first line, data and prose</summary>

Source lines: [HTML+ERB](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L3150-L3166), [Dockerfile](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L1814-L1829), [fish](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L9448-L9458), [Gemfile.lock](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L2576-L2584), [RDoc](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml#L6575-L6583).

![The blocks of HTML+ERB, Dockerfile, fish, Gemfile.lock and RDoc with their line numbers. Comments explain the lines that ASP.NET does not have.](docs/images/linguist-cases.png)

</details>

Each entry then has its Hello World. These are the samples of [ASP.NET](examples/%23017%20ASP.NET/README.md), [HTML+ERB](examples/%23283%20HTML%2BERB/README.md), [Dockerfile](examples/%23168%20Dockerfile/README.md) and [fish](examples/%23816%20fish/README.md).

![Four Hello World files with a comment on every line, the result and the program that showed it.](docs/images/hello-world-samples.png)

The project uses the [file of Linguist commit 538da05](https://github.com/github-linguist/linguist/blob/538da05f034fa5c83bd81df128d144e208898da3/lib/linguist/languages.yml) of September 21, 2026, with SHA-256 `183243e30496ba53f5f8743b0e39c9f0e0bccc5a32639f7b541cc2285db0e043`. Entries keep its order, from `#001 1C Enterprise` to `#836 xBase`.

Each example folder has a README with the commands, the expected result and the limits. The samples also cover all **1749** pairs of language and file extension; the rank is about the main sample only. Some of those files come from [third parties](tracking/STATUS.md).

More records: [verification history](tracking/HISTORY.md), [toolchain audit](tracking/AUDIT_20261218_OFFICIAL_TOOLCHAINS.md), [status](tracking/STATUS.md), [extensions](tracking/EXTENSIONS.md), [GitHub statistics](tracking/GITHUB_CURRENT.md).

## Find and verify examples

See [AGENTS.md](AGENTS.md) and the [agent guide](docs/AGENT_GUIDE.md). The [JSON index](tracking/agent_index.json) lists paths, toolchains, commands, evidence and ranks without relying on GitHub code search.

```sh
python tools/query_corpus.py APL --json
python tools/query_corpus.py --extension .h --json
python tools/query_corpus.py --rank F --json
python tools/query_corpus.py --check-index
python tools/corpus.py audit
python tools/extension_coverage.py audit
```

The query tool lists commands without running them. Verification of the main sample does not certify its extension variants.

## GitHub statistics

On 2026-12-13 GitHub reported all 578 names for this repository. Only the samples are counted: the Dex, the documentation, the trackers, the logs and the tools are excluded through `.gitattributes`. GitHub Pages serves the `site/` directory through the [Pages workflow](.github/workflows/pages.yml).

## Licensing and attribution

The [MIT license](LICENSE) covers original project material. The [license scope](docs/LICENSING.md) distinguishes original material, imports, and trademarks. The Linguist reference retains its MIT license. Third party adaptations retain their licenses and notices in the relevant directories.

The Dex includes **16 original logos with documented permissions** and screenshots of sample output, shown under the terms of the makers of the programs. The [attribution page](https://amrierscuo.github.io/github-linguist-hello-world-corpus/attributions.html) records the sources and conditions of the logos and the screenshots, along with the font and library licenses. The 100% picture uses the same emblems: six of these logos, 68 screenshots, and drawings for the other entries. The project MIT license does not cover logos, screenshots, trademarks, or other third party material.

This project is independent of GitHub and the language authors. Names and logos identify the technologies and do not imply endorsement.
