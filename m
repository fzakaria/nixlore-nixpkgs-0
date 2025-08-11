From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.16.1 -> 8.17.1
Date: Mon, 11 Aug 2025 22:08:21 +0000
Message-ID: <429195.c3177037733@nixpkgs.nixlore.dev>
In-Reply-To: <429195@nixpkgs.nixlore.dev>
References: <429195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429195#issuecomment-3177037733
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429195`
Commit: [`58fe787809479305dfed630ae25db62ed1ab29b8`](https://github.com/NixOS/nixpkgs/commit/58fe787809479305dfed630ae25db62ed1ab29b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58fe787809479305dfed630ae25db62ed1ab29b8..pull/429195/head))
Merge: [`ee858b1178d139f94a84e68e4b29b8e974529bf0`](https://github.com/NixOS/nixpkgs/commit/ee858b1178d139f94a84e68e4b29b8e974529bf0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16884872740

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc

  :white_check_mark: 58 packages built:

- chatd
- ente-desktop
- factoriolab
- faircamp
- gancio
- imaginary
- imgproxy
- immich
- joplin
- lemmy-ui
- librechat
- mastodon
- netlify-cli
- nip2
- opencloud
- pds
- photoprism
- pingvin-share.backend
- pingvin-share.frontend
- pleroma
- previewqt
- psitransfer
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- qq
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- sharkey
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- walker
- waveterm
- ytfzf
- zipline

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc

  :white_check_mark: 58 packages built:

- chatd
- ente-desktop
- factoriolab
- faircamp
- gancio
- imaginary
- imgproxy
- immich
- joplin
- lemmy-ui
- librechat
- mastodon
- netlify-cli
- nip2
- opencloud
- pds
- photoprism
- pingvin-share.backend
- pingvin-share.frontend
- pleroma
- previewqt
- psitransfer
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- qq
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- sharkey
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- walker
- waveterm
- ytfzf
- zipline

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- librechat
- sharkey

  :x: 3 packages still failing to build (also failed on master):

- ente-desktop
- imgproxy
- pds

  :white_check_mark: 43 packages built:

- chatd
- factoriolab
- faircamp
- imaginary
- lemmy-ui
- netlify-cli
- nip2
- opencloud
- pingvin-share.backend
- pingvin-share.frontend
- pleroma
- previewqt
- psitransfer
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- ytfzf

---
### `aarch64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- sharkey

  :x: 2 packages still failing to build (also failed on master):

- ente-desktop
- pds

  :white_check_mark: 45 packages built:

- chatd
- factoriolab
- faircamp
- imaginary
- imgproxy
- lemmy-ui
- librechat
- netlify-cli
- nip2
- opencloud
- pingvin-share.backend
- pingvin-share.frontend
- pleroma
- previewqt
- psitransfer
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.man
- vipsdisp
- ytfzf
