From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.network: skip flaky ResourceVanished test
Date: Sun, 29 Nov 2026 13:26:54 +0000
Message-ID: <592097.c7256544748@nixpkgs.nixlore.dev>
In-Reply-To: <592097@nixpkgs.nixlore.dev>
References: <592097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592097#issuecomment-7256544748
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently fixed in 3.2.14.0, so we can revert this after the next Stackage bump.

Did so in https://github.com/NixOS/nixpkgs/pull/591265/changes/2e0e9e60c59f9235fc5e8ae51d499f63447480e2
