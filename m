From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: 1.14.0 -> 1.16.0
Date: Thu, 19 Nov 2026 16:51:39 +0000
Message-ID: <588814.rc4632083605@nixpkgs.nixlore.dev>
In-Reply-To: <588814.patch.882815c710fd@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev> <588814.patch.882815c710fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814#discussion_r4632083605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch b/pkgs/development/haskell-modules/patches/highs-lp-highs-1.16.patch

Let's not use the patch you originally wrote, but the one that was ultimately used upstream: https://hub.darcs.net/thielema/highs-lp/patch/2bd559ad5108c16e2ec9fa401d206ea20fa79889#src/Numeric/HiGHS/LP/Private.hs
