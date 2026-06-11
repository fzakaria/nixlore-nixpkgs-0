From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Thu, 11 Jun 2026 18:24:45 +0000
Message-ID: <530420.rc3398200566@nixpkgs.nixlore.dev>
In-Reply-To: <530420.rc3396624546@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.rc3396624546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3398200566
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  nixosTests,
> +  nix-update-script,
> +  pkg-config,
> +  rustc,
> +  rustPlatform,
> +  sqlite,
> +  stdenv,
> +  wrapGAppsHook3,

resolved in f96349516c0fa1d7fac7fea40b9535c5c9503db3
