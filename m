From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: various fixes around Cabal 3.18
Date: Mon, 31 Aug 2026 11:42:00 +0000
Message-ID: <553005.c5477792483@nixpkgs.nixlore.dev>
In-Reply-To: <553005@nixpkgs.nixlore.dev>
References: <553005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553005#issuecomment-5477792483
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should at least patch `entropy` and jailbreak `hpack` (at least in the `cabalInstallOverlay`) before merging so cabal2nix-unstable can be built.
