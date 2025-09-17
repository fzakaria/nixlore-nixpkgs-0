From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: 2025-09-09 -> 2025-09-15
Date: Wed, 17 Sep 2025 18:11:46 +0000
Message-ID: <443219.c3304071206@nixpkgs.nixlore.dev>
In-Reply-To: <443219@nixpkgs.nixlore.dev>
References: <443219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443219#issuecomment-3304071206
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With [NixOS/cabal2nix#671](https://github.com/NixOS/cabal2nix/pull/671) we now need to backport that to master as well, otherwise any run on master will break Eval.

Not technically true (https://github.com/NixOS/nixpkgs/pull/443479#issuecomment-3304068906), but I think it's a good idea either way.
