From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.eigenpy: 3.13.0 -> 3.14.0 + clean, jrl-cmakemodules: fix, python3Packages.coal: add python3Packages.eigenpy.withCholmod support
Date: Mon, 07 Dec 2026 09:56:49 +0000
Message-ID: <597560.c7478350909@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560#issuecomment-7478350909
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's better :)

## :white_check_mark: `nixpkgs-review` result for [#597560](https://github.com/NixOS/nixpkgs/pull/597560)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`30de345`](https://github.com/Defelo/nixpkgs-review-gha/commit/30de345bb65afb5f658c361e32570df834e622d9))

Command: `nixpkgs-review pr 597560 --build-args='-j 1 --cores 4'`
Commit: [`6899c8c313610064179f97d7c70261d1374d0702`](https://github.com/NixOS/nixpkgs/commit/6899c8c313610064179f97d7c70261d1374d0702) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6899c8c313610064179f97d7c70261d1374d0702..pull/597560/head))
Merge: [`1a7c3e70123e3b29f1c9863e065311302884140c`](https://github.com/NixOS/nixpkgs/commit/1a7c3e70123e3b29f1c9863e065311302884140c)

Logs: https://github.com/nim65s/nixpkgs-review-gha/actions/runs/47699193974/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 45 packages built:

- coal
- casadi
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- crocoddyl
- aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.aligator
- python313Packages.nanoeigenpy
- python313Packages.ndcurves
- python313Packages.aerosandbox
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.neuralfoil
- python313Packages.tsid
- python313Packages.qpsolvers
- python313Packages.mim-solvers
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.aligator
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.aerosandbox
- python314Packages.pinocchio
- python314Packages.neuralfoil
- python314Packages.proxsuite
- python314Packages.tsid
- qgv
- python314Packages.qpsolvers
- tsid
- toppra
- python314Packages.mim-solvers

---
### `aarch64-linux`

  :white_check_mark: 45 packages built:

- coal
- casadi
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- crocoddyl
- aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.aerosandbox
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.crocoddyl
- python313Packages.aligator
- python313Packages.ndcurves
- python313Packages.nanoeigenpy
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.neuralfoil
- python313Packages.tsid
- python314Packages.aerosandbox
- python313Packages.mim-solvers
- python314Packages.casadi
- python314Packages.coal
- python314Packages.aligator
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.crocoddyl
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.mim-solvers
- python314Packages.tsid
- qgv
- toppra
- tsid
- python313Packages.qpsolvers
- python314Packages.qpsolvers

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 45 packages built:

- aligator
- casadi
- coal
- crocoddyl
- eiquadprog
- example-robot-data
- haskellPackages.casadi-bindings-internal
- jrl-cmakemodules
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.qpsolvers
- python313Packages.tsid
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.qpsolvers
- python314Packages.tsid
- qgv
- toppra
- tsid
