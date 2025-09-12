From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add `mikatammi` AND add mikatammi as a maintainer to botan-bindings and botan-low
Date: Fri, 12 Sep 2025 15:14:35 +0000
Message-ID: <442357.c3285681309@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357#issuecomment-3285681309
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder should I also run some of the scripts under `regenerate-hackage-packages.sh`?

I tried to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` but I ran into this issue https://github.com/NixOS/nixpkgs/issues/400784 , which I got bypassed by running it with Nix 2.24, but it does not add me as a maintainer into the `pkgs/development/haskell-modules/hackage-packages.nix`
