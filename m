From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-09-14
Date: Mon, 14 Sep 2026 22:11:59 +0000
Message-ID: <563355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563355
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-09-14, at commit 24193b5ac2932093c7cb53b051030a15b51619ff.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@24193b5
- Nixpkgs upstream reference: NixOS/nixpkgs@3364443

## Package updates

:white_check_mark: 52 packages updated
| Package | Change |
| --- | --- |
| `bookly` | `5.0.0` → `5.1.0` |
| `bypst` | `0.4.0` → `0.5.0` |
| `chalks` | `0.1.0` → `0.1.1` |
| `cleanified-hpi-research-proposal` | `0.2.0` → `0.3.0` |
| `conic-toan` | `0.3.6` → `0.3.8` |
| `ctyp` | `0.3.1` → `0.3.2` |
| `dorodango` | `0.2.0` → `0.3.0` |
| `exercise-bank` | `0.6.3` → `0.6.4` |
| `fei-thesis` | `0.0.2` → `0.0.7` |
| `fretwork` | `0.3.0` → `0.4.0` |
| `genotypst` | `0.11.0` → `0.12.0` |
| `haita` | `0.3.0` → `0.4.0` |
| `harvard-gsas-thesis-oat` | `0.1.5` → `0.1.6` |
| `haw-hamburg` | `0.9.0` → `0.10.0` |
| `haw-hamburg-bachelor-thesis` | `0.9.0` → `0.10.0` |
| `haw-hamburg-expose` | `0.9.0` → `0.10.0` |
| `haw-hamburg-master-thesis` | `0.9.0` → `0.10.0` |
| `haw-hamburg-report` | `0.9.0` → `0.10.0` |
| `invoice-pro` | `0.4.1` → `0.4.2` |
| `kinetic-kit` | `0.1.0` → `0.1.1` |
| `kzn-ma` | `0.1.0` → `0.1.1` |
| `letterloom` | `3.0.1` → `3.0.2` |
| `malos-presets` | `1.4.0` → `1.5.0` |
| `mastermind` | `0.2.0` → `0.2.1` |
| `merman` | `0.2.0` → `0.3.0` |
| `mesa` | `0.4.0` → `0.5.1` |
| `meshpad` | `0.1.0` → `0.1.1` |
| `minerva-thesis` | `0.2.4` → `0.3.0` |
| `modern-ucas-thesis` | `0.2.0` → `0.3.0` |
| `modernpro-coverletter` | `1.0.0` → `1.0.2` |
| `modernpro-cv` | `2.1.0` → `2.1.1` |
| `molfig` | `0.1.4` → `0.1.5` |
| `mousse-notes` | `1.1.0` → `2.0.0` |
| `moustaches` | `0.1.0` → `0.1.1` |
| `nonodraw` | `1.0.0` → `1.0.1` |
| `phonokit` | `0.5.13` → `0.5.15` |
| `porygon` | `0.1.0` → `0.1.1` |
| `presio` | `0.2.2` → `0.2.3` |
| `ribbony` | `0.1.0` → `0.1.1` |
| `sang-math` | `1.0.4` → `1.0.5` |
| `sanity` | `0.1.0` → `0.2.0` |
| `scoryst` | `0.1.3` → `0.2.0` |
| `shadowed` | `0.3.0` → `0.4.0` |
| `siefken-syllabus` | `0.1.0` → `1.0.0` |
| `slydekit` | `0.3.0` → `0.4.1` |
| `ssrn-scribe` | `0.10.0` → `0.10.1` |
| `starchy-junia` | `0.2.0` → `0.2.1` |
| `synkit` | `0.0.41` → `0.1.0` |
| `taskize` | `0.2.9` → `0.2.10` |
| `typograph` | `0.2.1` → `0.3.0` |
| `verseatile` | `0.2.1` → `0.2.2` |
| `vlna` | `0.3.0` → `0.4.0` |

:new: 38 packages added
| Package | Version |
| --- | --- |
| `alcyone` | `0.1.0` |
| `algol-code` | `0.1.0` |
| `arabic-exam-kit` | `0.1.0` |
| `araby-book` | `0.1.0` |
| `bme-vik-azslab-thesis` | `1.0.0` |
| `cgreet` | `0.2.1` |
| `chalkdeck` | `0.1.0` |
| `check-six` | `0.1.0` |
| `chengsi` | `0.1.0` |
| `community-urban-housing-lease-contract` | `0.1.0` |
| `dgs` | `0.0.1` |
| `drawstring` | `0.1.0` |
| `ea-nasir` | `0.1.0` |
| `erna` | `0.2.0` |
| `faboxyst` | `0.1.0` |
| `figchild` | `0.1.0` |
| `ftn77-thesis` | `0.2.0` |
| `geomtools` | `0.1.0` |
| `itemplate` | `0.1.0` |
| `jxl-loader` | `0.4.0` |
| `kangaroo` | `0.1.0` |
| `malos-book-style` | `1.0.0` |
| `marius-dhbw-thesis` | `0.1.0` |
| `master-piece-ntnu` | `0.3.0` |
| `measured-jair` | `0.1.0` |
| `mise-en-place` | `0.1.0` |
| `modern-scut-thesis` | `0.1.0` |
| `monofolio` | `0.1.0` |
| `pythagorean-spiral` | `0.1.0` |
| `sci-brain-slides` | `0.1.0` |
| `screen-scripted` | `0.1.0` |
| `socialyst` | `0.1.0` |
| `sprig` | `0.1.0` |
| `tableframe` | `0.1.0` |
| `typstage` | `0.1.1` |
| `vanilla-aruco` | `0.1.0` |
| `visual-cetz` | `0.1.0` |
| `vote-card` | `0.1.0` |

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 151 packages built:

- typstPackages.alcyone
- typstPackages.algol-code
- typstPackages.arabic-exam-kit
- typstPackages.araby-book
- typstPackages.bme-vik-azslab-thesis
- typstPackages.bookly
- typstPackages.bookly_5_0_0
- typstPackages.bypst
- typstPackages.bypst_0_4_0
- typstPackages.cgreet
- typstPackages.chalkdeck
- typstPackages.chalks
- typstPackages.chalks_0_1_0
- typstPackages.check-six
- typstPackages.chengsi
- typstPackages.cleanified-hpi-research-proposal
- typstPackages.cleanified-hpi-research-proposal_0_2_0
- typstPackages.community-urban-housing-lease-contract
- typstPackages.conic-toan
- typstPackages.conic-toan_0_3_6
- typstPackages.conic-toan_0_3_7
- typstPackages.ctyp
- typstPackages.ctyp_0_3_1
- typstPackages.dgs
- typstPackages.dorodango
- typstPackages.dorodango_0_2_0
- typstPackages.drawstring
- typstPackages.ea-nasir
- typstPackages.erna
- typstPackages.erna_0_1_0
- typstPackages.exercise-bank
- typstPackages.exercise-bank_0_6_3
- typstPackages.faboxyst
- typstPackages.fei-thesis
- typstPackages.fei-thesis_0_0_2
- typstPackages.figchild
- typstPackages.fretwork
- typstPackages.fretwork_0_3_0
- typstPackages.ftn77-thesis
- typstPackages.ftn77-thesis_0_1_0
- typstPackages.genotypst
- typstPackages.genotypst_0_11_0
- typstPackages.geomtools
- typstPackages.haita
- typstPackages.haita_0_3_0
- typstPackages.harvard-gsas-thesis-oat
- typstPackages.harvard-gsas-thesis-oat_0_1_5
- typstPackages.haw-hamburg
- typstPackages.haw-hamburg-bachelor-thesis
- typstPackages.haw-hamburg-bachelor-thesis_0_9_0
- typstPackages.haw-hamburg-expose
- typstPackages.haw-hamburg-expose_0_9_0
- typstPackages.haw-hamburg-master-thesis
- typstPackages.haw-hamburg-master-thesis_0_9_0
- typstPackages.haw-hamburg-report
- typstPackages.haw-hamburg-report_0_9_0
- typstPackages.haw-hamburg_0_9_0
- typstPackages.invoice-pro
- typstPackages.invoice-pro_0_4_1
- typstPackages.itemplate
- typstPackages.jxl-loader
- typstPackages.jxl-loader_0_3_0
- typstPackages.kangaroo
- typstPackages.kinetic-kit
- typstPackages.kinetic-kit_0_1_0
- typstPackages.kzn-ma
- typstPackages.kzn-ma_0_1_0
- typstPackages.letterloom
- typstPackages.letterloom_3_0_1
- typstPackages.malos-book-style
- typstPackages.malos-presets
- typstPackages.malos-presets_1_4_0
- typstPackages.marius-dhbw-thesis
- typstPackages.master-piece-ntnu
- typstPackages.mastermind
- typstPackages.mastermind_0_2_0
- typstPackages.measured-jair
- typstPackages.merman
- typstPackages.merman_0_2_0
- typstPackages.mesa
- typstPackages.mesa_0_4_0
- typstPackages.mesa_0_5_0
- typstPackages.meshpad
- typstPackages.meshpad_0_1_0
- typstPackages.minerva-thesis
- typstPackages.minerva-thesis_0_2_4
- typstPackages.mise-en-place
- typstPackages.modern-scut-thesis
- typstPackages.modern-ucas-thesis
- typstPackages.modern-ucas-thesis_0_2_0
- typstPackages.modernpro-coverletter
- typstPackages.modernpro-coverletter_1_0_0
- typstPackages.modernpro-coverletter_1_0_1
- typstPackages.modernpro-cv
- typstPackages.modernpro-cv_2_1_0
- typstPackages.molfig
- typstPackages.molfig_0_1_4
- typstPackages.monofolio
- typstPackages.mousse-notes
- typstPackages.mousse-notes_1_1_0
- typstPackages.moustaches
- typstPackages.moustaches_0_1_0
- typstPackages.nonodraw
- typstPackages.nonodraw_1_0_0
- typstPackages.phonokit
- typstPackages.phonokit_0_5_13
- typstPackages.phonokit_0_5_14
- typstPackages.porygon
- typstPackages.porygon_0_1_0
- typstPackages.presio
- typstPackages.presio_0_2_2
- typstPackages.pythagorean-spiral
- typstPackages.ribbony
- typstPackages.ribbony_0_1_0
- typstPackages.sang-math
- typstPackages.sang-math_1_0_4
- typstPackages.sanity
- typstPackages.sanity_0_1_0
- typstPackages.sci-brain-slides
- typstPackages.scoryst
- typstPackages.scoryst_0_1_3
- typstPackages.screen-scripted
- typstPackages.shadowed
- typstPackages.shadowed_0_3_0
- typstPackages.siefken-syllabus
- typstPackages.siefken-syllabus_0_1_0
- typstPackages.slydekit
- typstPackages.slydekit_0_3_0
- typstPackages.slydekit_0_4_0
- typstPackages.socialyst
- typstPackages.sprig
- typstPackages.ssrn-scribe
- typstPackages.ssrn-scribe_0_10_0
- typstPackages.starchy-junia
- typstPackages.starchy-junia_0_2_0
- typstPackages.synkit
- typstPackages.synkit_0_0_41
- typstPackages.tableframe
- typstPackages.taskize
- typstPackages.taskize_0_2_9
- typstPackages.typograph
- typstPackages.typograph_0_2_1
- typstPackages.typstage
- typstPackages.typstage_0_1_0
- typstPackages.vanilla-aruco
- typstPackages.verseatile
- typstPackages.verseatile_0_2_1
- typstPackages.visual-cetz
- typstPackages.vlna
- typstPackages.vlna_0_3_0
- typstPackages.vote-card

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563355
base-commit: 521bcd9b0dcb64da9f49bbfd8c85a3797c304f1c
