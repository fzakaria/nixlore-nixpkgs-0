From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gzdoom,uzdoom,zmusic: change dynamic linking to static
Date: Mon, 07 Sep 2026 12:37:35 +0000
Message-ID: <560575.rc3949791054@nixpkgs.nixlore.dev>
In-Reply-To: <560575.rc3945544061@nixpkgs.nixlore.dev>
References: <560575@nixpkgs.nixlore.dev> <560575.rc3945544061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560575#discussion_r3949791054
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
> @@ -121,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        Gliczy
>        keenanweaver
> +      r4v3n6101

Done!
