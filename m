From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc912: 9.12.3 -> 9.12.4.20260606
Date: Tue, 09 Jun 2026 15:01:09 +0000
Message-ID: <529900.c4661092284@nixpkgs.nixlore.dev>
In-Reply-To: <529900@nixpkgs.nixlore.dev>
References: <529900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529900#issuecomment-4661092284
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my limited experience HLS tends to come last anyway. No objections to merging this (and the hackage bump in my PR, but maybe update it once more) and run another full build.

As an aside: Preliminary testing of GHC versions is beneficial to the ecosystem as well, so even if this breaks something that's worth it, on the way to a GHC 9.12.x without regressions.
