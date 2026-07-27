From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.haskell-language-server: build with cabal-install 3.14
Date: Mon, 27 Jul 2026 20:03:52 +0000
Message-ID: <546105.c5096213695@nixpkgs.nixlore.dev>
In-Reply-To: <546105@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105#issuecomment-5096213695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546105`
Commit: `5c38bd2ead24c47309c63cf4998bbbb44be6f776`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server

  :white_check_mark: 5 packages built:

- haskell-language-server
- haskell.package-list
- haskellPackages.haskell-language-server (haskell.packages.ghc912.haskell-language-server)
- haskellPackages.cabal-add
- haskellPackages.cabal-install_3_14_2_0
