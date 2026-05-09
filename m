From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrupdate: skip single-precision QR-update tests on aarch64-linux
Date: Sat, 09 May 2026 07:50:02 +0000
Message-ID: <518293.c4411948732@nixpkgs.nixlore.dev>
In-Reply-To: <518293@nixpkgs.nixlore.dev>
References: <518293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518293#issuecomment-4411948732
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518293`
Commit: [`4aff83d96bc8186f0cee4c36097f2f6c65685209`](https://github.com/NixOS/nixpkgs/commit/4aff83d96bc8186f0cee4c36097f2f6c65685209) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aff83d96bc8186f0cee4c36097f2f6c65685209..pull/518293/head))
Merge: [`3e348a069f7a2f82c4957a515cdfb8dd404c532c`](https://github.com/NixOS/nixpkgs/commit/3e348a069f7a2f82c4957a515cdfb8dd404c532c)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25594821729

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :x: 1 package failed to build:

- minc_widgets

  :white_check_mark: 67 packages built:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.datatypes
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.zeromq
- openems
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- qrupdate
- vpv

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
