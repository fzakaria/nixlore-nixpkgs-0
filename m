From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-mac-integration: 3.0.1 -> 3.0.2
Date: Sat, 31 Oct 2026 21:18:22 +0000
Message-ID: <581470.c6549263240@nixpkgs.nixlore.dev>
In-Reply-To: <581470@nixpkgs.nixlore.dev>
References: <581470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581470#issuecomment-6549263240
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581470`
Commit: [`be78b02932702598dd06aa333113c627309435e7`](https://github.com/NixOS/nixpkgs/commit/be78b02932702598dd06aa333113c627309435e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be78b02932702598dd06aa333113c627309435e7..pull/581470/head))
Merge: [`5d92723e54ab45e04262f6a107ffd6b66c02918f`](https://github.com/NixOS/nixpkgs/commit/5d92723e54ab45e04262f6a107ffd6b66c02918f)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/41221909974/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fusesoc

  :x: 13 packages still failing to build (also failed on master):

- haskellPackages.gi-gtkosxapplication
- haskellPackages.gtk-mac-integration
- haskellPackages.gtk3-mac-integration
- hikounomizu
- manga-cli
- python313Packages.cynthion
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps

  :white_check_mark: 45 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- cynthion
- darktable
- dblatexFull
- dia
- diagrams-as-code
- glasgow
- gtk-mac-integration (gtk-mac-integration-gtk3)
- gtk-mac-integration-gtk2
- gtkwave
- hackneyed
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- k40-whisperer
- rep (kakounePlugins.rep)
- lyra-cursors
- mcy
- numix-cursor-theme
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.diagrams
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.osc-diagram
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.diagrams
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.osc-diagram
- yosys (python314Packages.yosys)
- qalculate-gtk
- sby
- silice
- yosys-bluespec
- yosys-ghdl
