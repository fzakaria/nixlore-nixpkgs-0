From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-desktop: 2.0.0 -> 2.0.0-unstable-2026-08-31
Date: Thu, 22 Oct 2026 16:08:20 +0000
Message-ID: <575247.rc4350679420@nixpkgs.nixlore.dev>
In-Reply-To: <575247.rc4330655973@nixpkgs.nixlore.dev>
References: <575247@nixpkgs.nixlore.dev> <575247.rc4330655973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575247#discussion_r4350679420
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
> @@ -15,13 +15,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "jellyfin-desktop";
> -  version = "2.0.0";
> +  version = "2.0.0-unstable-2026-08-31";

you are right, lgtm!
