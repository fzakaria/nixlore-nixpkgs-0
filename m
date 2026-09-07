From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cson: migrate to pyproject
Date: Mon, 07 Sep 2026 16:00:05 +0000
Message-ID: <560872.c5573136095@nixpkgs.nixlore.dev>
In-Reply-To: <560872@nixpkgs.nixlore.dev>
References: <560872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560872#issuecomment-5573136095
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 560872`
Commit: [`536489d1f58075e6578d2f5d21c0b07e8ebed5dc`](https://github.com/NixOS/nixpkgs/commit/536489d1f58075e6578d2f5d21c0b07e8ebed5dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/536489d1f58075e6578d2f5d21c0b07e8ebed5dc..pull/560872/head))
Merge: [`2dd986863ae34f2f36f96860b2522426729b07d1`](https://github.com/NixOS/nixpkgs/commit/2dd986863ae34f2f36f96860b2522426729b07d1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/34120582920/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.texlive.binaries
- yosys-bluespec

  :white_check_mark: 33 packages built:

- advi
- apostrophe
- asymptote
- avrdude
- avrdudess
- bluespec
- fastcap
- go-away
- haskellPackages.reanimate
- klipper-firmware
- klipper-flash
- mmixware
- ne
- nuweb
- opentx
- python313Packages.cson
- python314Packages.cson
- qmk
- ravedude
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFullWithDocs
- texliveMedium
- tinygo
- xyce
- xyce-parallel
- zettlr

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.texlive.binaries
- yosys-bluespec

  :white_check_mark: 30 packages built:

- advi
- apostrophe
- asymptote
- avrdude
- avrdudess
- bluespec
- fastcap
- go-away
- haskellPackages.reanimate
- klipper-firmware
- klipper-flash
- mmixware
- ne
- nuweb
- opentx
- python313Packages.cson
- python314Packages.cson
- qmk
- ravedude
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFullWithDocs
- texliveMedium
- tinygo

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- tests.texlive.binaries
- yosys-bluespec

  :white_check_mark: 19 packages built:

- advi
- asymptote
- bluespec
- haskellPackages.reanimate
- mmixware
- ne
- nuweb
- python313Packages.cson
- python314Packages.cson
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFullWithDocs
- texliveMedium
