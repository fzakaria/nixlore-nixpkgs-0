From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.hnix-store-{core,remote}: restrict to < 0.7
Date: Sat, 13 Sep 2025 14:14:08 +0000
Message-ID: <442633.c3288435351@nixpkgs.nixlore.dev>
In-Reply-To: <442633@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633#issuecomment-3288435351
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested

- [x] dhall-nix
- [x] dhall-nixpkgs
- [x] hnix, hnix-store-* (except hnix-store-db which is broken for unrelated reasons)
- [x] update-nix-fetchgit
- [x] cachix
