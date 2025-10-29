From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: 1.15.2 -> 1.16.1
Date: Wed, 29 Oct 2025 14:24:40 +0000
Message-ID: <455276.rc2473428061@nixpkgs.nixlore.dev>
In-Reply-To: <455276.rc2472689273@nixpkgs.nixlore.dev>
References: <455276@nixpkgs.nixlore.dev> <455276.rc2472689273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455276#discussion_r2473428061
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "zizmor";
> -  version = "1.15.2";
> +  version = "1.16.0";

Bumped to 1.16.1
