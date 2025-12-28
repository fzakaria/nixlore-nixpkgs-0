From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9123: init at 9.12.3
Date: Sun, 28 Dec 2025 09:26:08 +0000
Message-ID: <474597.c3694600086@nixpkgs.nixlore.dev>
In-Reply-To: <474597@nixpkgs.nixlore.dev>
References: <474597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474597#issuecomment-3694600086
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskell.packages.ghc9123.cabal2nix, haskell.packages.ghc9123.interpolate compile, so I think this is good enough to merge. As said, updating the default version will have to wait for another Hackage bump.
