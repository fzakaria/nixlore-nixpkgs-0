From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc91{0,2}: provide LLVM compatible assembler
Date: Thu, 11 Sep 2025 13:51:04 +0000
Message-ID: <440761.c3280839951@nixpkgs.nixlore.dev>
In-Reply-To: <440761@nixpkgs.nixlore.dev>
References: <440761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440761#issuecomment-3280839951
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and tested

- [x] tests.haskell.ghcWithPackages
- [x] haskell.packages.ghc963.tls (aarch64-linux)
- [x] haskell.packages.ghc963.tls (aarch64-darwin)

Does anyone want to take another look?
