From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.14.0 -> 0.15.0
Date: Fri, 06 Feb 2026 21:23:01 +0000
Message-ID: <487740.rc2776063188@nixpkgs.nixlore.dev>
In-Reply-To: <487740.patch.78bee42eee2c@nixpkgs.nixlore.dev>
References: <487740@nixpkgs.nixlore.dev> <487740.patch.78bee42eee2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487740#discussion_r2776063188
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -71,20 +71,20 @@
> [...]
>    };
>  
>    libcavaSrc = fetchFromGitHub {
>      owner = "LukashonakV";
>      repo = "cava";
> -    tag = "0.10.4";
> -    hash = "sha256-9eTDqM+O1tA/3bEfd1apm8LbEcR9CVgELTIspSVPMKM=";
> +    tag = "0.10.6";

[v0.10.7-beta](https://github.com/LukashonakV/cava/releases/tag/v0.10.7-beta)
