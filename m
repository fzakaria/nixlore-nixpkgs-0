From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] symengine: modernize; fix downstream build with cmake v4
Date: Sun, 05 Oct 2025 16:20:59 +0000
Message-ID: <447644.c3369162329@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644#issuecomment-3369162329
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447644`
Commit: `8fc576329f9bbe0a04937e31a0f9b5945392fd78`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

  :white_check_mark: 12 packages built:

- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- symengine
- symengine.dev
