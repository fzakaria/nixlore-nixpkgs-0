From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] judy: add dev & man outputs
Date: Mon, 26 Jan 2026 15:02:26 +0000
Message-ID: <482252.c3800045238@nixpkgs.nixlore.dev>
In-Reply-To: <482252@nixpkgs.nixlore.dev>
References: <482252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482252#issuecomment-3800045238
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482252`
Commit: `596390832b62e34ebd79926753c523db993a3571`

---
### `aarch64-darwin`

  :x: 61 packages failed to build:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist
- gtkwave
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man (mariadb_114.man)
- mariadb_1011
- mariadb_1011.man
- mariadb_106
- mariadb_106.man
- mariadb_118
- mariadb_118.man
- mcy
- nanomq
- ncps
- ocamlPackages.caqti-driver-mariadb
- ocamlPackages.mariadb
- ocamlPackages_latest.caqti-driver-mariadb
- ocamlPackages_latest.mariadb
- ocsp-server
- openroad
- php82Extensions.memprof
- php83Extensions.memprof
- phpExtensions.memprof (php84Extensions.memprof)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- yosys (python313Packages.yosys)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.edalize
- python314Packages.edalize.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.yosys
- sby
- silice
- snipe-it
- yosys-bluespec

  :white_check_mark: 4 packages built:

- judy
- judy.dev
- judy.man
- stress-ng
