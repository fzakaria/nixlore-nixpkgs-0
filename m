From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Wed, 15 Jul 2026 06:13:38 +0000
Message-ID: <542082.rc3584891517@nixpkgs.nixlore.dev>
In-Reply-To: <542082.patch.62de022b90b0@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev> <542082.patch.62de022b90b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#discussion_r3584891517
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix

Why did you opt to not replace these as well?
