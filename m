From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuigreet: 0.9.1 -> 0.11.0, switch to GitHub org
Date: Wed, 12 Aug 2026 15:16:48 +0000
Message-ID: <548163.rc3767733467@nixpkgs.nixlore.dev>
In-Reply-To: <548163.rc3767581678@nixpkgs.nixlore.dev>
References: <548163@nixpkgs.nixlore.dev> <548163.rc3767581678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548163#discussion_r3767733467
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
> @@ -8,16 +8,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "tuigreet";
> -  version = "0.9.1";
> +  version = "0.11.0";

Done in e518c80ca49b13e2680ea21f648082370de1faee
