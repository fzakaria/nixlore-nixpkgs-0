From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syntaqlite: 0.7.1 -> 0.12.1
Date: Wed, 14 Oct 2026 17:15:41 +0000
Message-ID: <553135.rc4273963197@nixpkgs.nixlore.dev>
In-Reply-To: <553135.patch.d910fec0765a@nixpkgs.nixlore.dev>
References: <553135@nixpkgs.nixlore.dev> <553135.patch.d910fec0765a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553135#discussion_r4273963197
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syntaqlite/package.nix b/pkgs/by-name/sy/syntaqlite/package.nix
> @@ -7,18 +7,18 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "syntaqlite";
> -  version = "0.7.1";
> +  version = "0.12.1";

Note that [version 0.13.0](https://github.com/LalitMaganti/syntaqlite/releases/tag/v0.13.0) is now available.
