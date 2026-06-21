From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: patch for compatibility with semaphore-compat-2.0.0
Date: Sun, 21 Jun 2026 00:33:01 +0000
Message-ID: <531658.rc3447709230@nixpkgs.nixlore.dev>
In-Reply-To: <531658.rc3409848938@nixpkgs.nixlore.dev>
References: <531658@nixpkgs.nixlore.dev> <531658.rc3409848938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531658#discussion_r3447709230
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -106,7 +123,19 @@ with haskellLib;
>            # to bogus references to some dependencies.

done
