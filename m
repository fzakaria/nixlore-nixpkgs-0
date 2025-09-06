From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 23:10:44 +0000
Message-ID: <440271.c3263275913@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3263275913
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds right; so GHC ≥ 9.10 need `clang` adding to their runtime dependencies, but it’s not related to this PR at least.

https://github.com/NixOS/nixpkgs/pull/440761
