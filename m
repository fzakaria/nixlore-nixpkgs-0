From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [3/10]
Date: Sun, 11 Oct 2026 00:49:09 +0000
Message-ID: <566991.rc4239765022@nixpkgs.nixlore.dev>
In-Reply-To: <566991.patch.2f491975b363@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev> <566991.patch.2f491975b363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991#discussion_r4239765022
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/ephoto/default.nix b/pkgs/desktops/enlightenment/ephoto/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Image viewer and editor written using the Enlightenment Foundation Libraries";
>      mainProgram = "ephoto";
> -    homepage = "https://www.smhouston.us/ephoto/";
> +    homepage = "https://enlightenment.org/";

https://www.enlightenment.org/about-ephoto
