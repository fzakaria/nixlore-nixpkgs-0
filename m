From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [6/10]
Date: Sat, 26 Sep 2026 11:42:02 +0000
Message-ID: <567133.rc4111266715@nixpkgs.nixlore.dev>
In-Reply-To: <567133.patch.50694c503708@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev> <567133.patch.50694c503708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133#discussion_r4111266715
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Tcl scripting language";
> -    homepage = "https://www.tcl.tk/";
> +    homepage = "https://core.tcl-lang.org/tcl/";

same here
