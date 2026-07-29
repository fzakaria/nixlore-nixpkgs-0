From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conglomerate: fix version
Date: Wed, 29 Jul 2026 13:54:38 +0000
Message-ID: <546880.rc3674922371@nixpkgs.nixlore.dev>
In-Reply-To: <546880.rc3672010342@nixpkgs.nixlore.dev>
References: <546880@nixpkgs.nixlore.dev> <546880.rc3672010342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546880#discussion_r3674922371
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conglomerate/package.nix b/pkgs/by-name/co/conglomerate/package.nix
> @@ -14,7 +14,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "conglomerate";
> -  version = "unstable-2023-01-19";
> +  version = "1.6.80-unstable-2023-01-18";

Yeah- I'm now realizing that GitHub is the only Git hosting service I have a timezone configured in, so I have been assuming EDT was UTC on GitHub commits.
