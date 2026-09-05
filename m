From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Sat, 05 Sep 2026 13:51:31 +0000
Message-ID: <558615.c5552263220@nixpkgs.nixlore.dev>
In-Reply-To: <558615@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#issuecomment-5552263220
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you don't necessarily need to fix Cabal 3.14 on GHC 9.14 - but could instead use a different version of Cabal for HLS, as well.

See https://github.com/NixOS/nixpkgs/pull/560211, where I was able to use Cabal 3.16 to build HLS.
