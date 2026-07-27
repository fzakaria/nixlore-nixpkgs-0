From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Mon, 27 Jul 2026 06:41:45 +0000
Message-ID: <542871.c5088116036@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5088116036
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542871 --skip-package-regex .*sage.*`
Commit: `1aa63b2df19f34d15c2a506b22ac2d86a02dd069`

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader

  :white_check_mark: 36 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r
