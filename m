From: "objectprototype" <objectprototype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.1.2 -> 1.2.0
Date: Thu, 23 Oct 2025 17:43:42 +0000
Message-ID: <454744.rc2456375079@nixpkgs.nixlore.dev>
In-Reply-To: <454744.rc2454028099@nixpkgs.nixlore.dev>
References: <454744@nixpkgs.nixlore.dev> <454744.rc2454028099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454744#discussion_r2456375079
X-GitHub-Login: objectprototype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -5,27 +5,27 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ly";
> -  version = "1.1.2";
> +  version = "1.2.0";
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "AnErrupTion";

done! please see https://github.com/NixOS/nixpkgs/pull/454744/commits/1129efc97648a1cf30a0c135beb378b97f87e170 for these changes
