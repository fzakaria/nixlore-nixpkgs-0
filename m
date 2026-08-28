From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-08-28
Date: Fri, 28 Aug 2026 10:00:46 +0000
Message-ID: <557342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557342
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-08-28, at commit 68b77e01d8e6f97ba8d6be976252d4752152a4fd.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@68b77e0
- Nixpkgs upstream reference: NixOS/nixpkgs@13ebd04

## Package updates

:white_check_mark: 70 packages updated
| Package | Change |
| --- | --- |
| `beautiframe` | `0.4.0` → `0.4.5` |
| `blockst` | `0.2.1` → `0.3.0` |
| `bookly` | `4.1.3` → `5.0.0` |
| `calepin` | `0.0.1` → `0.1.0` |
| `calloutly` | `1.1.0` → `1.2.0` |
| `chordish` | `0.2.2` → `0.2.3` |
| `classic-thesis-uct` | `0.1.1` → `0.1.3` |
| `clean-dhbw` | `0.5.0` → `0.6.0` |
| `clean-othaw` | `0.3.6` → `0.3.7` |
| `community-cnam-thesis` | `0.1.0` → `0.1.1` |
| `conic-toan` | `0.3.2` → `0.3.6` |
| `ctz-euclide` | `0.2.0` → `0.3.0` |
| `decasify` | `0.11.3` → `0.11.4` |
| `dhbw-oderso` | `2.3.0` → `2.4.0` |
| `digidraw` | `0.9.2` → `0.9.3` |
| `easy-hgb-thesis` | `0.1.0` → `0.2.1` |
| `easy-wi-hwr` | `0.1.2` → `0.1.3` |
| `endfield-doc` | `0.1.1` → `0.1.2` |
| `enja-bib` | `0.1.0` → `0.2.0` |
| `ethz-cadmo-inspired-thesis` | `0.1.0` → `0.2.0` |
| `exercise-bank` | `0.6.1` → `0.6.3` |
| `forum-acusticum-2026` | `0.1.0` → `0.1.1` |
| `fretwork` | `0.1.0` → `0.3.0` |
| `functable` | `0.1.0` → `0.2.0` |
| `g-exam` | `0.4.4` → `0.4.5` |
| `gribouille` | `0.6.0` → `0.7.0` |
| `invoice-pro` | `0.4.0` → `0.4.1` |
| `kthesis` | `0.1.7` → `0.1.8` |
| `letterloom` | `3.0.0` → `3.0.1` |
| `maquette` | `0.1.2` → `0.1.3` |
| `mastermind` | `0.1.0` → `0.2.0` |
| `merman` | `0.1.0` → `0.2.0` |
| `mesa` | `0.1.0` → `0.4.0` |
| `min-book` | `1.5.0` → `1.5.1` |
| `modern-wku-thesis` | `0.1.2` → `0.1.3` |
| `modernpro-cv` | `2.0.0` → `2.1.0` |
| `molchemist` | `0.1.4` → `0.1.5` |
| `molfig` | `0.1.3` → `0.1.4` |
| `navigator` | `0.1.6` → `0.1.7` |
| `nexus-tools` | `0.2.0` → `0.3.0` |
| `oasis-align` | `0.3.3` → `0.4.1` |
| `patstdlib` | `0.3.2` → `0.3.3` |
| `payqr-swiss` | `0.4.1` → `0.5.0` |
| `pdf-decorating` | `0.1.0` → `0.1.1` |
| `phonokit` | `0.5.12` → `0.5.13` |
| `pku-thesis-pass` | `0.2.0` → `0.3.1` |
| `pointless-size` | `0.1.2` → `0.1.3` |
| `primaviz` | `0.8.0` → `0.10.0` |
| `prismath` | `0.1.0` → `0.2.0` |
| `ratchet` | `0.0.1` → `0.0.4` |
| `scribbling-hm` | `0.1.9` → `0.1.10` |
| `scripst` | `1.1.1` → `1.1.2` |
| `simple-plot` | `1.0.0` → `1.1.0` |
| `structured-uib` | `0.1.0` → `0.2.0` |
| `suboutline` | `0.3.0` → `0.3.1` |
| `supercharged-dhbw` | `3.4.1` → `3.5.0` |
| `taskize` | `0.2.8` → `0.2.9` |
| `tcdm` | `0.0.3` → `0.0.4` |
| `theoframe` | `0.2.0` → `0.3.7` |
| `timble` | `1.2.1` → `1.3.0` |
| `touying-simpres` | `0.1.0` → `0.2.0` |
| `transl` | `0.2.0` → `0.2.1` |
| `typed-scores` | `0.3.0` → `0.5.0` |
| `typed-smiles` | `0.10.0` → `0.11.0` |
| `typhoon` | `0.1.2` → `0.2.0` |
| `typsium-ghs` | `0.1.1` → `0.1.2` |
| `typsium-iso-7010` | `0.1.1` → `0.1.2` |
| `typsy` | `0.2.4` → `0.2.5` |
| `wired-ieee` | `1.0.0` → `1.0.1` |
| `zero` | `0.6.1` → `0.7.0` |

:new: 56 packages added
| Package | Version |
| --- | --- |
| `abbrev` | `0.1.7` |
| `aimesymb` | `0.1.0` |
| `automosaic` | `0.1.0` |
| `axodendron` | `0.1.1` |
| `cardinal-su-thesis` | `0.1.0` |
| `caterpillar` | `0.1.0` |
| `cekinar` | `0.1.0` |
| `community-pens-report` | `0.1.0` |
| `datehog` | `0.1.1` |
| `definitely-not-tue-thesis` | `0.1.0` |
| `dorodango` | `0.2.0` |
| `eskd-drafting` | `0.1.0` |
| `exp-resume` | `0.1.2` |
| `fei-thesis` | `0.0.2` |
| `fernmind` | `0.1.0` |
| `ficons` | `0.1.0` |
| `hanko-kitei` | `0.1.0` |
| `iarticle` | `0.1.1` |
| `implicplot` | `0.2.0` |
| `intl-math` | `0.1.0` |
| `invaria` | `0.2.0` |
| `kinetic-kit` | `0.1.0` |
| `kulemt` | `2.2.0` |
| `lamportian-dramatis` | `0.2.0` |
| `longops` | `0.1.1` |
| `materially` | `0.1.0` |
| `meshpad` | `0.1.0` |
| `min-writing` | `0.1.0` |
| `modern-mailmerge` | `0.1.0` |
| `mosaic` | `0.0.1` |
| `moustaches` | `0.1.0` |
| `oak-grove` | `0.1.0` |
| `packrat` | `0.1.0` |
| `polycv` | `0.1.1` |
| `prefigure` | `0.1.0` |
| `probabilitree` | `0.1.3` |
| `remetente` | `0.2.0` |
| `resume-ofa` | `0.1.0` |
| `ribon` | `0.1.0` |
| `rirekisho-ofa` | `0.1.0` |
| `sanity` | `0.1.0` |
| `scrawl` | `0.1.0` |
| `shokumu-keirekisho-ofa` | `0.1.0` |
| `slydekit` | `0.3.0` |
| `sourcecraft` | `0.1.0` |
| `stacked` | `0.1.0` |
| `sudo-docs` | `0.1.0` |
| `telepresentation` | `0.1.0` |
| `typed-physics` | `0.1.1` |
| `typograph` | `0.2.1` |
| `typograph-zx` | `0.1.0` |
| `u3tudo` | `0.2.0` |
| `ukw-bipg-unofficial-thesis` | `0.1.0` |
| `universal-tongji-thesis` | `0.1.0` |
| `xyzrender-rustyp` | `0.1.0` |
| `zero-calc` | `0.7.0` |

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 235 packages built:

- typstPackages.abbrev
- typstPackages.abbrev_0_1_0
- typstPackages.abbrev_0_1_1
- typstPackages.abbrev_0_1_2
- typstPackages.abbrev_0_1_3
- typstPackages.abbrev_0_1_4
- typstPackages.abbrev_0_1_5
- typstPackages.abbrev_0_1_6
- typstPackages.aimesymb
- typstPackages.automosaic
- typstPackages.axodendron
- typstPackages.axodendron_0_1_0
- typstPackages.beautiframe
- typstPackages.beautiframe_0_4_0
- typstPackages.blockst
- typstPackages.blockst_0_2_1
- typstPackages.bookly
- typstPackages.bookly_4_1_3
- typstPackages.calepin
- typstPackages.calepin_0_0_1
- typstPackages.calloutly
- typstPackages.calloutly_1_1_0
- typstPackages.cardinal-su-thesis
- typstPackages.caterpillar
- typstPackages.cekinar
- typstPackages.chordish
- typstPackages.chordish_0_2_2
- typstPackages.classic-thesis-uct
- typstPackages.classic-thesis-uct_0_1_1
- typstPackages.classic-thesis-uct_0_1_2
- typstPackages.clean-dhbw
- typstPackages.clean-dhbw_0_5_0
- typstPackages.clean-othaw
- typstPackages.clean-othaw_0_3_6
- typstPackages.community-cnam-thesis
- typstPackages.community-cnam-thesis_0_1_0
- typstPackages.community-pens-report
- typstPackages.conic-toan
- typstPackages.conic-toan_0_3_2
- typstPackages.conic-toan_0_3_3
- typstPackages.conic-toan_0_3_4
- typstPackages.conic-toan_0_3_5
- typstPackages.ctz-euclide
- typstPackages.ctz-euclide_0_2_0
- typstPackages.datehog
- typstPackages.decasify
- typstPackages.decasify_0_11_3
- typstPackages.definitely-not-tue-thesis
- typstPackages.dhbw-oderso
- typstPackages.dhbw-oderso_2_3_0
- typstPackages.digidraw
- typstPackages.digidraw_0_9_2
- typstPackages.dorodango
- typstPackages.dorodango_0_1_0
- typstPackages.easy-hgb-thesis
- typstPackages.easy-hgb-thesis_0_1_0
- typstPackages.easy-hgb-thesis_0_2_0
- typstPackages.easy-wi-hwr
- typstPackages.easy-wi-hwr_0_1_2
- typstPackages.endfield-doc
- typstPackages.endfield-doc_0_1_1
- typstPackages.enja-bib
- typstPackages.enja-bib_0_1_0
- typstPackages.eskd-drafting
- typstPackages.ethz-cadmo-inspired-thesis
- typstPackages.ethz-cadmo-inspired-thesis_0_1_0
- typstPackages.exercise-bank
- typstPackages.exercise-bank_0_6_1
- typstPackages.exercise-bank_0_6_2
- typstPackages.exp-resume
- typstPackages.exp-resume_0_1_1
- typstPackages.fei-thesis
- typstPackages.fernmind
- typstPackages.ficons
- typstPackages.forum-acusticum-2026
- typstPackages.forum-acusticum-2026_0_1_0
- typstPackages.fretwork
- typstPackages.fretwork_0_1_0
- typstPackages.fretwork_0_2_0
- typstPackages.functable
- typstPackages.functable_0_1_0
- typstPackages.g-exam
- typstPackages.g-exam_0_4_4
- typstPackages.gribouille
- typstPackages.gribouille_0_6_0
- typstPackages.hanko-kitei
- typstPackages.iarticle
- typstPackages.iarticle_0_1_0
- typstPackages.implicplot
- typstPackages.implicplot_0_1_0
- typstPackages.intl-math
- typstPackages.invaria
- typstPackages.invoice-pro
- typstPackages.invoice-pro_0_4_0
- typstPackages.kinetic-kit
- typstPackages.kthesis
- typstPackages.kthesis_0_1_7
- typstPackages.kulemt
- typstPackages.lamportian-dramatis
- typstPackages.lamportian-dramatis_0_1_0
- typstPackages.letterloom
- typstPackages.letterloom_3_0_0
- typstPackages.longops
- typstPackages.longops_0_1_0
- typstPackages.maquette
- typstPackages.maquette_0_1_2
- typstPackages.mastermind
- typstPackages.mastermind_0_1_0
- typstPackages.mastermind_0_1_1
- typstPackages.materially
- typstPackages.merman
- typstPackages.merman_0_1_0
- typstPackages.mesa
- typstPackages.mesa_0_1_0
- typstPackages.mesa_0_2_0
- typstPackages.meshpad
- typstPackages.min-book
- typstPackages.min-book_1_5_0
- typstPackages.min-writing
- typstPackages.modern-mailmerge
- typstPackages.modern-wku-thesis
- typstPackages.modern-wku-thesis_0_1_2
- typstPackages.modernpro-cv
- typstPackages.modernpro-cv_2_0_0
- typstPackages.molchemist
- typstPackages.molchemist_0_1_4
- typstPackages.molfig
- typstPackages.molfig_0_1_3
- typstPackages.mosaic
- typstPackages.moustaches
- typstPackages.navigator
- typstPackages.navigator_0_1_6
- typstPackages.nexus-tools
- typstPackages.nexus-tools_0_2_0
- typstPackages.oak-grove
- typstPackages.oasis-align
- typstPackages.oasis-align_0_3_3
- typstPackages.oasis-align_0_4_0
- typstPackages.packrat
- typstPackages.patstdlib
- typstPackages.patstdlib_0_3_2
- typstPackages.payqr-swiss
- typstPackages.payqr-swiss_0_4_1
- typstPackages.pdf-decorating
- typstPackages.pdf-decorating_0_1_0
- typstPackages.phonokit
- typstPackages.phonokit_0_5_12
- typstPackages.pku-thesis-pass
- typstPackages.pku-thesis-pass_0_2_0
- typstPackages.pku-thesis-pass_0_3_0
- typstPackages.pointless-size
- typstPackages.pointless-size_0_1_2
- typstPackages.polycv
- typstPackages.prefigure
- typstPackages.primaviz
- typstPackages.primaviz_0_8_0
- typstPackages.primaviz_0_9_0
- typstPackages.primaviz_0_9_1
- typstPackages.prismath
- typstPackages.prismath_0_1_0
- typstPackages.probabilitree
- typstPackages.ratchet
- typstPackages.ratchet_0_0_1
- typstPackages.ratchet_0_0_3
- typstPackages.remetente
- typstPackages.remetente_0_1_0
- typstPackages.resume-ofa
- typstPackages.ribon
- typstPackages.rirekisho-ofa
- typstPackages.sanity
- typstPackages.scrawl
- typstPackages.scribbling-hm
- typstPackages.scribbling-hm_0_1_9
- typstPackages.scripst
- typstPackages.scripst_1_1_1
- typstPackages.shokumu-keirekisho-ofa
- typstPackages.simple-plot
- typstPackages.simple-plot_1_0_0
- typstPackages.slydekit
- typstPackages.slydekit_0_1_0
- typstPackages.slydekit_0_2_0
- typstPackages.sourcecraft
- typstPackages.stacked
- typstPackages.structured-uib
- typstPackages.structured-uib_0_1_0
- typstPackages.suboutline
- typstPackages.suboutline_0_3_0
- typstPackages.sudo-docs
- typstPackages.supercharged-dhbw
- typstPackages.supercharged-dhbw_3_4_1
- typstPackages.taskize
- typstPackages.taskize_0_2_8
- typstPackages.tcdm
- typstPackages.tcdm_0_0_3
- typstPackages.telepresentation
- typstPackages.theoframe
- typstPackages.theoframe_0_2_0
- typstPackages.theoframe_0_3_0
- typstPackages.theoframe_0_3_5
- typstPackages.theoframe_0_3_6
- typstPackages.timble
- typstPackages.timble_1_2_1
- typstPackages.touying-simpres
- typstPackages.touying-simpres_0_1_0
- typstPackages.transl
- typstPackages.transl_0_2_0
- typstPackages.typed-physics
- typstPackages.typed-physics_0_1_0
- typstPackages.typed-scores
- typstPackages.typed-scores_0_3_0
- typstPackages.typed-scores_0_4_0
- typstPackages.typed-smiles
- typstPackages.typed-smiles_0_10_0
- typstPackages.typhoon
- typstPackages.typhoon_0_1_2
- typstPackages.typograph
- typstPackages.typograph-zx
- typstPackages.typograph_0_1_0
- typstPackages.typograph_0_2_0
- typstPackages.typsium-ghs
- typstPackages.typsium-ghs_0_1_1
- typstPackages.typsium-iso-7010
- typstPackages.typsium-iso-7010_0_1_1
- typstPackages.typsy
- typstPackages.typsy_0_2_4
- typstPackages.u3tudo
- typstPackages.u3tudo_0_1_0
- typstPackages.ukw-bipg-unofficial-thesis
- typstPackages.universal-tongji-thesis
- typstPackages.wired-ieee
- typstPackages.wired-ieee_1_0_0
- typstPackages.xyzrender-rustyp
- typstPackages.zero
- typstPackages.zero-calc
- typstPackages.zero_0_6_1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557342
base-commit: 142079344decf047e373f95f299a774ec71a20f1
