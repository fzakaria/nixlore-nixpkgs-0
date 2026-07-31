From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.texttable: migrate to pyproject
Date: Fri, 31 Jul 2026 14:44:21 +0000
Message-ID: <547775.c5144127957@nixpkgs.nixlore.dev>
In-Reply-To: <547775@nixpkgs.nixlore.dev>
References: <547775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547775#issuecomment-5144127957
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 547775`
Commit: [`c79205a3901594bf39984e965ca29a63a6733307`](https://github.com/NixOS/nixpkgs/commit/c79205a3901594bf39984e965ca29a63a6733307) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c79205a3901594bf39984e965ca29a63a6733307..pull/547775/head))
Merge: [`0409a5238417c0e5b9254b4942ccc4a9840534b9`](https://github.com/NixOS/nixpkgs/commit/0409a5238417c0e5b9254b4942ccc4a9840534b9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/30638126360/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :x: 5 packages failed to build:

- gamma-launcher
- python313Packages.iplotx
- python313Packages.rbtools
- python314Packages.iplotx
- python314Packages.rbtools

  :white_check_mark: 44 packages built:

- aqtinstall
- calibre-web
- crosspatch
- dumpyara
- esphome
- fahrplan
- flatten-references-graph
- mktxp
- py7zr
- python313Packages.comicapi
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.fickling
- python313Packages.graphtage
- python313Packages.igraph
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.py7zr
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.scikit-tda
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.textnets
- python313Packages.texttable
- python314Packages.comicapi
- python314Packages.explorerscript
- python314Packages.igraph
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.py7zr
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.scikit-tda
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.textnets
- python314Packages.texttable
- skytemple
- vcsi

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :x: 5 packages failed to build:

- gamma-launcher
- python313Packages.iplotx
- python313Packages.rbtools
- python314Packages.iplotx
- python314Packages.rbtools

  :white_check_mark: 42 packages built:

- aqtinstall
- calibre-web
- crosspatch
- dumpyara
- esphome
- fahrplan
- flatten-references-graph
- mktxp
- py7zr
- python313Packages.comicapi
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.fickling
- python313Packages.graphtage
- python313Packages.igraph
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.py7zr
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.textnets
- python313Packages.texttable
- python314Packages.comicapi
- python314Packages.explorerscript
- python314Packages.igraph
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.py7zr
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.textnets
- python314Packages.texttable
- skytemple
- vcsi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- checkov

  :x: 14 packages failed to build:

- aqtinstall
- calibre-web
- esphome
- py7zr
- python313Packages.comicapi
- python313Packages.fickling
- python313Packages.graphtage
- python313Packages.iplotx
- python313Packages.py7zr
- python313Packages.rbtools
- python314Packages.comicapi
- python314Packages.iplotx
- python314Packages.py7zr
- python314Packages.rbtools

  :white_check_mark: 24 packages built:

- fahrplan
- flatten-references-graph
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.igraph
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.pyexcel
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.scikit-tda
- python313Packages.textnets
- python313Packages.texttable
- python314Packages.explorerscript
- python314Packages.igraph
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.pyexcel
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.scikit-tda
- python314Packages.textnets
- python314Packages.texttable
- vcsi
