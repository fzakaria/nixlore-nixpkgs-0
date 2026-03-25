From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netifd: unstable-2023-11-27 -> 0-unstable-2026-02-26
Date: Wed, 25 Mar 2026 08:12:31 +0000
Message-ID: <501833.rc2986511929@nixpkgs.nixlore.dev>
In-Reply-To: <501833.rc2978384298@nixpkgs.nixlore.dev>
References: <501833@nixpkgs.nixlore.dev> <501833.rc2978384298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501833#discussion_r2986511929
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netifd/package.nix b/pkgs/by-name/ne/netifd/package.nix
> @@ -3,30 +3,32 @@
> [...]
>    pkg-config,
>    udebug,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "netifd";
> -  version = "unstable-2023-11-27";
> +  version = "unstable-2026-02-26";

Thank you for reviewing! Updated.
