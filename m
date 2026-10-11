From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [3/10]
Date: Sun, 11 Oct 2026 00:49:33 +0000
Message-ID: <566991.rc4239766230@nixpkgs.nixlore.dev>
In-Reply-To: <566991.patch.a8543e0c8258@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev> <566991.patch.a8543e0c8258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991#discussion_r4239766230
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fxlinuxprintutil/package.nix b/pkgs/by-name/fx/fxlinuxprintutil/package.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Optional configuration tool for fxlinuxprint";
> -    homepage = "https://onlinesupport.fujixerox.com";
> +    homepage = "https://www.support.xerox.com/";

https://support-fb.fujifilm.com/ ?
