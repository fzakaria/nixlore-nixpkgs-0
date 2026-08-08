From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: unbreak on darwin
Date: Sat, 08 Aug 2026 15:34:20 +0000
Message-ID: <539264.c5226793109@nixpkgs.nixlore.dev>
In-Reply-To: <539264@nixpkgs.nixlore.dev>
References: <539264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539264#issuecomment-5226793109
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 539264`
Commit: [`0c731a1dd81872186a3ecf92d534e931b87642d5`](https://github.com/NixOS/nixpkgs/commit/0c731a1dd81872186a3ecf92d534e931b87642d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c731a1dd81872186a3ecf92d534e931b87642d5..pull/539264/head))
Merge: [`a74a0194a5ee8bdf561c876c48a5b67828a06962`](https://github.com/NixOS/nixpkgs/commit/a74a0194a5ee8bdf561c876c48a5b67828a06962)

Triggered by @felbinger (26925347)
Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/31261749567/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- crowbar
- nemu
- tigervnc

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- crowbar
- nemu
- tigervnc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- octavePackages.dicom
- octavePackages.ocl
:white_check_mark: 62 packages built:

- crowbar
- dillo
- flamp
- fldigi
- fltk (fltk_1_3)
- fltk-minimal (fltk_1_3-minimal)
- gama
- gmsh
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.datatypes
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.zeromq
- python313Packages.gmsh
- python314Packages.gmsh
- tigervnc
