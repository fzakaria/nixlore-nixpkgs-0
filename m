From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 19:07:17 +0000
Message-ID: <440410.r3193745838@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#pullrequestreview-3193745838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine to me, but should this go to `staging` instead? It looks like it’d throw away a lot of the binaries on `haskell-updates`?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
