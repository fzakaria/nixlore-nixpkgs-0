From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [haskell-updates] ghc: 9.8.4 -> 9.10.2 / stackage LTS 23.27 -> LTS 24.2
Date: Tue, 29 Jul 2025 11:45:46 +0000
Message-ID: <429212.c3132098212@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212#issuecomment-3132098212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghc910` (i.e. `haskellPackages`) fully evaluates now on x86_64-linux, so this should be a good starting point.
