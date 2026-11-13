From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.0 -> 51.1
Date: Fri, 13 Nov 2026 12:08:10 +0000
Message-ID: <584116.rc4563064723@nixpkgs.nixlore.dev>
In-Reply-To: <584116.rc4562846200@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev> <584116.rc4562846200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116#discussion_r4563064723
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -32,13 +32,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gnome-maps";
> -  version = "51.0";
> +  version = "51.2";

This follows https://download.gnome.org/sources/gnome-build-meta/51/gnome-build-meta-51.1.news
