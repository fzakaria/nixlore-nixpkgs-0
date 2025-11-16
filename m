From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenmus: 6.0.1 -> 6.0.1-unstable-2025-09-15
Date: Sun, 16 Nov 2025 00:58:00 +0000
Message-ID: <459910.rc2530732845@nixpkgs.nixlore.dev>
In-Reply-To: <459910.rc2529739465@nixpkgs.nixlore.dev>
References: <459910@nixpkgs.nixlore.dev> <459910.rc2529739465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459910#discussion_r2530732845
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
> @@ -23,23 +23,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lenmus";
> -  version = "6.0.1";
> +  version = "6.0.1-unstable-2023-05-14";

Indeed. Not sure what happened there. :(
