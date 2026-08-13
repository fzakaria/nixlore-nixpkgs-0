From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9142: init at 9.14.1.20260728 [ghc-9.14.2-rc1]
Date: Thu, 13 Aug 2026 07:52:46 +0000
Message-ID: <551805.c5277589488@nixpkgs.nixlore.dev>
In-Reply-To: <551805@nixpkgs.nixlore.dev>
References: <551805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551805#issuecomment-5277589488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scrod and haskell-debugger now fail with 9.14.2, but this looks like API changes in an internal lib or something.

- https://hydra.nixos.org/build/341922196/step/174
- https://hydra.nixos.org/build/341922194/step/10
