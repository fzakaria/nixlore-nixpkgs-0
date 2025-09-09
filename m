From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: 2025-06-14 -> 2025-09-06
Date: Tue, 09 Sep 2025 03:57:19 +0000
Message-ID: <441324.rc2331943795@nixpkgs.nixlore.dev>
In-Reply-To: <441324.patch.64162e2b7f39@nixpkgs.nixlore.dev>
References: <441324@nixpkgs.nixlore.dev> <441324.patch.64162e2b7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441324#discussion_r2331943795
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -500315,7 +500314,6 @@ self: {
>          text
>          yaml
>        ];
> -      doCheck = false;

Expected?
