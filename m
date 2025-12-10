From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.selectolax: 0.4.4 -> 0.4.6
Date: Wed, 10 Dec 2025 07:54:22 +0000
Message-ID: <469412.rc2605579796@nixpkgs.nixlore.dev>
In-Reply-To: <469412.rc2604668802@nixpkgs.nixlore.dev>
References: <469412@nixpkgs.nixlore.dev> <469412.rc2604668802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469412#discussion_r2605579796
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lexbor";
> -  version = "2.6.0";
> +  version = "0-unstable-2025-11-24";

thx, did not know that
