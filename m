From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: remove fop dependency and correctly generate HTML doc
Date: Thu, 21 May 2026 20:33:01 +0000
Message-ID: <522762.c4512531789@nixpkgs.nixlore.dev>
In-Reply-To: <522762@nixpkgs.nixlore.dev>
References: <522762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522762#issuecomment-4512531789
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522762`
Commit: `83c59da4dae0ae2d784ce2439ad45fb6ff048741`

---
### `aarch64-darwin`

  :x: 32 packages failed to build:

- checkov
- checkov.dist
- flatten-references-graph
- flatten-references-graph.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist

  :white_check_mark: 4 packages built:

- igraph
- igraph.dev
- igraph.doc
- libleidenalg
