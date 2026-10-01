From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-10-01
Date: Thu, 01 Oct 2026 21:20:16 +0000
Message-ID: <569184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569184
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-10-01, at commit c2877069157fa9e325292d6141e5cd54b1e98ff7.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@c287706
- Nixpkgs upstream reference: NixOS/nixpkgs@67a3b45

## Package updates

:white_check_mark: 64 packages updated
| Package | Change |
| --- | --- |
| `abbrev` | `0.1.7` → `0.2.0` |
| `aero-dhbw` | `0.4.1` → `0.4.2` |
| `approximate-acmsmall` | `0.2.0` → `0.2.1` |
| `araby-book` | `0.1.0` → `0.2.0` |
| `bamdone-ieeeconf` | `0.1.3` → `0.1.4` |
| `beautiframe` | `0.4.5` → `0.4.6` |
| `beautitled` | `0.3.0` → `0.3.1` |
| `blockst` | `0.3.0` → `0.4.1` |
| `bookly` | `5.1.0` → `5.1.1` |
| `brilliant-cv` | `4.1.0` → `4.1.1` |
| `bulb` | `0.2.1` → `0.3.0` |
| `chengsi` | `0.1.0` → `0.1.2` |
| `classic-aau-report` | `0.3.1` → `0.3.2` |
| `clickworthy-resume` | `1.0.1` → `1.1.0` |
| `conic-toan` | `0.3.8` → `0.3.9` |
| `ctheorems` | `1.1.3` → `2.0.0` |
| `dgs` | `0.0.1` → `0.0.2` |
| `easy-hgb-thesis` | `0.2.1` → `0.2.2` |
| `examy` | `0.2.0` → `0.3.0` |
| `exercise-bank` | `0.6.4` → `0.6.5` |
| `faithful-acmart` | `0.1.0` → `0.2.0` |
| `fubell` | `0.1.0` → `0.2.0` |
| `gibz-script` | `0.1.0` → `0.2.0` |
| `invoice-pro` | `0.4.2` → `0.5.0` |
| `itemplate` | `0.1.0` → `0.1.5` |
| `js` | `0.1.3` → `0.1.4` |
| `longops` | `0.1.1` → `0.2.0` |
| `modern-hfut-report` | `0.1.0` → `0.1.1` |
| `modern-scut-thesis` | `0.1.0` → `0.1.1` |
| `molchemist` | `0.1.5` → `0.1.6` |
| `monofolio` | `0.1.0` → `0.1.1` |
| `mousse-notes` | `2.0.0` → `2.0.1` |
| `moustaches` | `0.1.1` → `0.1.2` |
| `navigator` | `0.1.7` → `0.1.8` |
| `non-boring-notes` | `0.1.0` → `0.1.1` |
| `nulite` | `0.1.0` → `0.2.0` |
| `pariman` | `0.2.2` → `0.2.3` |
| `phonokit` | `0.5.15` → `0.5.18` |
| `proteograph` | `0.2.4` → `0.2.5` |
| `qooklet` | `0.7.0` → `0.7.2` |
| `quati-abnt` | `0.1.0` → `0.2.0` |
| `sang-math` | `1.0.5` → `1.0.6` |
| `sanor` | `0.2.1` → `0.3.0` |
| `scholarly-tauthesis` | `0.22.0` → `0.23.1` |
| `scribbling-hm` | `0.1.10` → `0.1.11` |
| `scripst` | `1.1.2` → `1.1.3` |
| `slydekit` | `0.4.1` → `0.5.0` |
| `smartaref` | `0.1.0` → `0.1.1` |
| `synapse` | `0.1.0` → `0.1.1` |
| `tableau-icons` | `0.344.0` → `0.347.0` |
| `tgm-hit-thesis` | `0.4.0` → `0.5.0` |
| `theoframe` | `0.3.7` → `0.4.1` |
| `touying` | `0.7.4` → `0.8.0` |
| `touying-aqua` | `0.7.4` → `0.8.0` |
| `touying-liu-nyckel` | `0.1.1` → `0.1.2` |
| `touying-simpl-cau` | `0.2.1` → `0.2.2` |
| `tud-corporate-design-slides` | `0.1.0` → `0.2.0` |
| `typed-scores` | `0.5.0` → `0.5.1` |
| `typstage` | `0.1.1` → `0.2.0` |
| `unichar` | `0.4.0` → `0.4.1` |
| `vivid-cv` | `0.1.1` → `0.2.0` |
| `zen-zine` | `0.5.0` → `0.5.1` |
| `zero` | `0.7.0` → `0.7.1` |
| `zh-format` | `0.1.0` → `0.1.1` |

:new: 52 packages added
| Package | Version |
| --- | --- |
| `animo` | `0.1.1` |
| `atsthetic-cv` | `0.1.0` |
| `attributionistic` | `0.1.0` |
| `azubinachweis` | `0.1.1` |
| `bizu-sheet` | `0.1.0` |
| `booktyps` | `0.1.0` |
| `cetz-feynman-lite` | `0.1.0` |
| `cetz-fields` | `0.1.0` |
| `checkitoff` | `0.1.0` |
| `classic-uni-thesis` | `0.1.0` |
| `clean-htl` | `0.1.0` |
| `clean-ualberta-thesis` | `0.1.0` |
| `colophon` | `0.1.0` |
| `comozeidex` | `0.2.0` |
| `contexture` | `0.1.0` |
| `cyber-cv-letter` | `0.1.0` |
| `dol-theme` | `0.1.0` |
| `electrocentrale` | `0.1.0` |
| `exiftract` | `0.1.0` |
| `fast-layout` | `0.1.0` |
| `fom-thesis-unofficial` | `0.1.0` |
| `jilid` | `0.1.0` |
| `kamk-thesis` | `0.0.1` |
| `lambda-notes` | `0.1.0` |
| `latexy-book` | `0.0.1` |
| `ledger-rail` | `0.1.0` |
| `modern-szu-slides` | `0.1.0` |
| `modern-xdu-thesis` | `0.1.0` |
| `palimpsest` | `0.1.0` |
| `pg-thesis-unofficial` | `0.1.0` |
| `profmaquette-minimal` | `0.1.0` |
| `qrypst` | `0.1.1` |
| `quadrille` | `0.1.0` |
| `qualitree` | `0.1.0` |
| `rasko-europass` | `1.0.0` |
| `rubrol-invoice` | `0.1.0` |
| `satz` | `0.1.1` |
| `sdust` | `0.1.0` |
| `sepia-memo` | `0.2.0` |
| `shuimu-touying-zen` | `0.1.0` |
| `syddansk-lektion` | `0.1.0` |
| `symbolica` | `0.1.0` |
| `thaibreak` | `0.1.0` |
| `tlacuache-thesis-msc-pcm-unam` | `0.1.1` |
| `touying-simpl-cnu` | `0.0.2` |
| `touying-ufac-unofficial` | `0.1.0` |
| `triple-aaai` | `0.8.0` |
| `tuwien-geo-masterthesis` | `0.1.0` |
| `underhell` | `0.3.1` |
| `weeklendar` | `0.1.0` |
| `yaaacv` | `0.1.0` |
| `zhaji` | `0.1.0` |

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 191 packages built:

- typstPackages.abbrev
- typstPackages.abbrev_0_1_7
- typstPackages.aero-dhbw
- typstPackages.aero-dhbw_0_4_1
- typstPackages.animo
- typstPackages.approximate-acmsmall
- typstPackages.approximate-acmsmall_0_2_0
- typstPackages.araby-book
- typstPackages.araby-book_0_1_0
- typstPackages.atsthetic-cv
- typstPackages.attributionistic
- typstPackages.azubinachweis
- typstPackages.azubinachweis_0_1_0
- typstPackages.bamdone-ieeeconf
- typstPackages.bamdone-ieeeconf_0_1_3
- typstPackages.beautiframe
- typstPackages.beautiframe_0_4_5
- typstPackages.beautitled
- typstPackages.beautitled_0_3_0
- typstPackages.bizu-sheet
- typstPackages.blockst
- typstPackages.blockst_0_3_0
- typstPackages.blockst_0_4_0
- typstPackages.bookly
- typstPackages.bookly_5_1_0
- typstPackages.booktyps
- typstPackages.brilliant-cv
- typstPackages.brilliant-cv_4_1_0
- typstPackages.bulb
- typstPackages.bulb_0_2_1
- typstPackages.cetz-feynman-lite
- typstPackages.cetz-fields
- typstPackages.checkitoff
- typstPackages.chengsi
- typstPackages.chengsi_0_1_0
- typstPackages.classic-aau-report
- typstPackages.classic-aau-report_0_3_1
- typstPackages.classic-uni-thesis
- typstPackages.clean-htl
- typstPackages.clean-ualberta-thesis
- typstPackages.clickworthy-resume
- typstPackages.clickworthy-resume_1_0_1
- typstPackages.colophon
- typstPackages.comozeidex
- typstPackages.comozeidex_0_1_0
- typstPackages.conic-toan
- typstPackages.conic-toan_0_3_8
- typstPackages.contexture
- typstPackages.ctheorems
- typstPackages.ctheorems_1_1_3
- typstPackages.cyber-cv-letter
- typstPackages.dgs
- typstPackages.dgs_0_0_1
- typstPackages.dol-theme
- typstPackages.easy-hgb-thesis
- typstPackages.easy-hgb-thesis_0_2_1
- typstPackages.electrocentrale
- typstPackages.examy
- typstPackages.examy_0_2_0
- typstPackages.exercise-bank
- typstPackages.exercise-bank_0_6_4
- typstPackages.exiftract
- typstPackages.faithful-acmart
- typstPackages.faithful-acmart_0_1_0
- typstPackages.fast-layout
- typstPackages.fom-thesis-unofficial
- typstPackages.fubell
- typstPackages.fubell_0_1_0
- typstPackages.gibz-script
- typstPackages.gibz-script_0_1_0
- typstPackages.invoice-pro
- typstPackages.invoice-pro_0_4_2
- typstPackages.itemplate
- typstPackages.itemplate_0_1_0
- typstPackages.jilid
- typstPackages.js
- typstPackages.js_0_1_3
- typstPackages.kamk-thesis
- typstPackages.lambda-notes
- typstPackages.latexy-book
- typstPackages.ledger-rail
- typstPackages.longops
- typstPackages.longops_0_1_1
- typstPackages.modern-hfut-report
- typstPackages.modern-hfut-report_0_1_0
- typstPackages.modern-scut-thesis
- typstPackages.modern-scut-thesis_0_1_0
- typstPackages.modern-szu-slides
- typstPackages.modern-xdu-thesis
- typstPackages.molchemist
- typstPackages.molchemist_0_1_5
- typstPackages.monofolio
- typstPackages.monofolio_0_1_0
- typstPackages.mousse-notes
- typstPackages.mousse-notes_2_0_0
- typstPackages.moustaches
- typstPackages.moustaches_0_1_1
- typstPackages.navigator
- typstPackages.navigator_0_1_7
- typstPackages.non-boring-notes
- typstPackages.non-boring-notes_0_1_0
- typstPackages.nulite
- typstPackages.nulite_0_1_0
- typstPackages.palimpsest
- typstPackages.pariman
- typstPackages.pariman_0_2_2
- typstPackages.pg-thesis-unofficial
- typstPackages.phonokit
- typstPackages.phonokit_0_5_15
- typstPackages.phonokit_0_5_16
- typstPackages.phonokit_0_5_17
- typstPackages.profmaquette-minimal
- typstPackages.proteograph
- typstPackages.proteograph_0_2_4
- typstPackages.qooklet
- typstPackages.qooklet_0_7_0
- typstPackages.qooklet_0_7_1
- typstPackages.qrypst
- typstPackages.quadrille
- typstPackages.qualitree
- typstPackages.quati-abnt
- typstPackages.quati-abnt_0_1_0
- typstPackages.rasko-europass
- typstPackages.rubrol-invoice
- typstPackages.sang-math
- typstPackages.sang-math_1_0_5
- typstPackages.sanor
- typstPackages.sanor_0_2_1
- typstPackages.satz
- typstPackages.scholarly-tauthesis
- typstPackages.scholarly-tauthesis_0_22_0
- typstPackages.scholarly-tauthesis_0_23_0
- typstPackages.scribbling-hm
- typstPackages.scribbling-hm_0_1_10
- typstPackages.scripst
- typstPackages.scripst_1_1_2
- typstPackages.sdust
- typstPackages.sepia-memo
- typstPackages.shuimu-touying-zen
- typstPackages.slydekit
- typstPackages.slydekit_0_4_1
- typstPackages.smartaref
- typstPackages.smartaref_0_1_0
- typstPackages.syddansk-lektion
- typstPackages.symbolica
- typstPackages.synapse
- typstPackages.synapse_0_1_0
- typstPackages.tableau-icons
- typstPackages.tableau-icons_0_344_0
- typstPackages.tgm-hit-thesis
- typstPackages.tgm-hit-thesis_0_4_0
- typstPackages.thaibreak
- typstPackages.theoframe
- typstPackages.theoframe_0_3_7
- typstPackages.theoframe_0_4_0
- typstPackages.tlacuache-thesis-msc-pcm-unam
- typstPackages.tlacuache-thesis-msc-pcm-unam_0_1_0
- typstPackages.touying
- typstPackages.touying-aqua
- typstPackages.touying-aqua_0_7_4
- typstPackages.touying-liu-nyckel
- typstPackages.touying-liu-nyckel_0_1_1
- typstPackages.touying-simpl-cau
- typstPackages.touying-simpl-cau_0_2_1
- typstPackages.touying-simpl-cnu
- typstPackages.touying-simpl-cnu_0_0_1
- typstPackages.touying-ufac-unofficial
- typstPackages.touying_0_7_4
- typstPackages.triple-aaai
- typstPackages.tud-corporate-design-slides
- typstPackages.tud-corporate-design-slides_0_1_0
- typstPackages.tuwien-geo-masterthesis
- typstPackages.typed-scores
- typstPackages.typed-scores_0_5_0
- typstPackages.typstage
- typstPackages.typstage_0_1_1
- typstPackages.typstage_0_1_2
- typstPackages.underhell
- typstPackages.unichar
- typstPackages.unichar_0_4_0
- typstPackages.vivid-cv
- typstPackages.vivid-cv_0_1_1
- typstPackages.weeklendar
- typstPackages.yaaacv
- typstPackages.zen-zine
- typstPackages.zen-zine_0_5_0
- typstPackages.zero
- typstPackages.zero_0_7_0
- typstPackages.zh-format
- typstPackages.zh-format_0_1_0
- typstPackages.zhaji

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569184
base-commit: d28107c030a791cb4382a5741caf52b475f13cf8
