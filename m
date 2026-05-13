From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 4.1.2-unstable-2025-09-06 -> 4.1.4
Date: Wed, 13 May 2026 06:48:59 +0000
Message-ID: <519542.rc3232083188@nixpkgs.nixlore.dev>
In-Reply-To: <519542.rc3230034706@nixpkgs.nixlore.dev>
References: <519542@nixpkgs.nixlore.dev> <519542.rc3230034706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519542#discussion_r3232083188
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -30,13 +30,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "audit";
> -  version = "4.1.2-unstable-2025-09-06"; # fixes to non-static builds right after 4.1.2 release
> +  version = "4.1.4"; # fixes to non-static builds right after 4.1.2 release

Oh yeah oops, missed that, ty
