From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Thu, 30 Apr 2026 23:50:01 +0000
Message-ID: <511641.rc3171419440@nixpkgs.nixlore.dev>
In-Reply-To: <511641.patch.a7b486be9b08@nixpkgs.nixlore.dev>
References: <511641@nixpkgs.nixlore.dev> <511641.patch.a7b486be9b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641#discussion_r3171419440
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ircd-hybrid/package.nix b/pkgs/by-name/ir/ircd-hybrid/package.nix
> @@ -2,21 +2,23 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ircd-hybrid";
> -  version = "8.2.46";
> +  version = "8.2.47";
>  
>    src = fetchurl {

This is mirrored to GitHub (which we prefer over sourceforge). https://github.com/ircd-hybrid/ircd-hybrid
