From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Mon, 13 Oct 2025 20:15:07 +0000
Message-ID: <440976.c3398928382@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3398928382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking into ghc948Binary.

I'm not exactly sure whether that refers to "bootstrap GHC 9.6.7 from GHC 9.4.8 bindist" or "cross-compile ghc948Binary via tarballs". In either case, we should be able to do it once you have results and don't need to block here.
