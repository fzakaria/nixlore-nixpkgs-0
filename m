From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kismet: 2023-07-R2 -> 2025-09-R1 (+test fix)
Date: Wed, 29 Oct 2025 16:40:53 +0000
Message-ID: <455673.rc2474220737@nixpkgs.nixlore.dev>
In-Reply-To: <455673.rc2474046458@nixpkgs.nixlore.dev>
References: <455673@nixpkgs.nixlore.dev> <455673.rc2474046458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455673#discussion_r2474220737
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kismet/package.nix b/pkgs/by-name/ki/kismet/package.nix
> @@ -31,13 +34,13 @@
>  
>  stdenv.mkDerivation (finalPackage: {
>    pname = "kismet";
> -  version = "2023-07-R2";
> +  version = "2025-09-R1";

Right? The newer features are pretty great:

https://www.kismetwireless.net/posts/kismet-2025-09-r1/
