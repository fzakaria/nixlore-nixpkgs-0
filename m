From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: 3.7.7 -> 3.7.8
Date: Tue, 28 Oct 2025 19:26:46 +0000
Message-ID: <445251.rc2470794163@nixpkgs.nixlore.dev>
In-Reply-To: <445251.patch.2727137b7155@nixpkgs.nixlore.dev>
References: <445251@nixpkgs.nixlore.dev> <445251.patch.2727137b7155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445251#discussion_r2470794163
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
> @@ -22,8 +22,8 @@ stdenv.mkDerivation {
>      domain = "gitlab.inria.fr";
>      owner = "taktuk";
>      repo = "taktuk";
> -    rev = "dcd763e389a414f540b43674cbc63752176f1ce3"; # does not tag releases
> -    hash = "sha256-CerOBn1VDiKFLaW2WXv6wLxfcqy1H3dlF70lrequbog=";
> +    rev = "e7126aeaa310d89c05dbe0629be422ee3eeb1c76"; # does not tag releases

>does not tag releases

It appears upstream has provided a tag for version 3.7.8.
https://gitlab.inria.fr/taktuk/taktuk/-/tags/version-3.7.8
