From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskell.packages.ghc914: test more packages
Date: Thu, 13 Aug 2026 11:28:51 +0000
Message-ID: <552232.c5279812488@nixpkgs.nixlore.dev>
In-Reply-To: <552232@nixpkgs.nixlore.dev>
References: <552232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552232#issuecomment-5279812488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested everything with GHC 9.14.1 except for HLS which I might try to fix in another PR (or maybe @maralorn is able to look at it soon).

I'll add jobs for 9.14.2, too, so we can look for regressions a little bit.
