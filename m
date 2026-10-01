From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.16.0 -> 5.1.0
Date: Thu, 01 Oct 2026 17:41:35 +0000
Message-ID: <563004.c5937042365@nixpkgs.nixlore.dev>
In-Reply-To: <563004@nixpkgs.nixlore.dev>
References: <563004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563004#issuecomment-5937042365
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563004`
Commit: `3707036baf65c5d1b330eab2c2f6a0a858bfb53e`

---
### `x86_64-linux`

  ⏩ 43 packages marked as broken and skipped:

- haskellPackages.Quelea
- haskellPackages.camfort
- haskellPackages.copilot-cbmc
- haskellPackages.copilot-frp-sketch
- haskellPackages.arduino-copilot
- haskellPackages.copilot-sbv
- haskellPackages.copilot-verifier
- haskellPackages.copilot-visualizer
- haskellPackages.crucible-llvm
- haskellPackages.crux-llvm
- haskellPackages.expressions-z3
- haskellPackages.ez3
- haskellPackages.grisette-monad-coroutine
- haskellPackages.hedgehog-gen-json
- haskellPackages.cryptol
- haskellPackages.liquid-base
- haskellPackages.liquid-containers
- haskellPackages.liquid-finfield
- haskellPackages.liquid-ghc-prim
- haskellPackages.liquid-parallel
- haskellPackages.liquid-platform
- haskellPackages.liquid-prelude
- haskellPackages.liquid-vector
- haskellPackages.locked-poll
- haskellPackages.ntha
- haskellPackages.quickcheck-regex
- haskellPackages.liquid-bytestring
- haskellPackages.quickcheck-relaxng
- haskellPackages.safe-coupling
- haskellPackages.sbv-program
- haskellPackages.sbvPlugin
- haskellPackages.scheduling
- haskellPackages.sketch-frp-copilot
- haskellPackages.target
- haskellPackages.verifiable-expressions
- haskellPackages.z3-encoding
- haskellPackages.zephyr-copilot
- haskellPackages.regex-genex
- haskellPackages.quick-process
- klee
- libbap
- ocamlPackages.bap
- ocamlPackages_latest.bap

  ❌ 21 packages failed to build:

- angr-management
- hal-hardware-analyzer
- haskellPackages.copilot-language_4_7
- haskellPackages.copilot_4_7
- haskellPackages.copilot-libraries_4_7
- haskellPackages.liquidhaskell-boot_0_9_12_2_1
- haskellPackages.liquidhaskell_0_9_12_2_1
- haskellPackages.liquid-fixpoint_0_9_6_3_5
- haskellPackages.sbv_14_0
- haskellPackages.ogma-core_1_13_0
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.pysfcgal
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.angr
- python314Packages.pysfcgal
- z3-tptp
- python313Packages.tinygrad
- python314Packages.tinygrad

  ✅ 81 packages built:

- acl2
- circt
- alive2
- boogie
- dafny
- cynthion
- fstar
- glasgow
- haskellPackages.copilot
- haskellPackages.copilot-libraries
- haskellPackages.copilot-theorem
- haskellPackages.crackNum
- haskellPackages.copilot-language
- haskellPackages.grisette
- haskellPackages.hz3
- haskellPackages.linearEqSolver
- haskellPackages.hasmtlib
- haskellPackages.liquid-fixpoint
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- ghidra-extensions.kaiju
- haskellPackages.rest-rewrite
- haskellPackages.sbv
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-z3
- haskellPackages.z3
- iprover
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages.z3
- openshell
- owi
- pony-corral
- ponyc
- isabelle
- isabelle-components.isabelle-linter
- key
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.claripy
- prusa-slicer
- python313Packages.deal-solver
- python313Packages.deal
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.model-checker
- python313Packages.pylddwrap
- python313Packages.cynthion
- python313Packages.icontract
- python313Packages.z3-solver
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python313Packages.bap
- python314Packages.bap
- python314Packages.claripy
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.icontract
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.model-checker
- python314Packages.pylddwrap
- python313Packages.tilelang
- python314Packages.tilelang
- z3
- sail-riscv
- sby
- simbaplusplus
- solc
- super-slicer
- super-slicer-beta
- symcc
- python314Packages.cynthion
- tlaps
- vampire
- ugarit
