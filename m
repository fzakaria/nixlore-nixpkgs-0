From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: 5.0.0 -> 5.1.1
Date: Tue, 22 Jul 2025 14:07:30 +0000
Message-ID: <427457.rc2222659795@nixpkgs.nixlore.dev>
In-Reply-To: <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev> <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457#discussion_r2222659795
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
> @@ -17,7 +17,7 @@
>  
>  let
>    # This package should be updated together with pkgs/by-name/ca/carburetor/package.nix
> -  version = "5.0.0";
> +  version = "5.1.0";

The versions used to be in sync before. But on this release there's no 5.1.1 for tractor.
