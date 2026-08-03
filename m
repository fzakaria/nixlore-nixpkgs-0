From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2026.5.3 -> 2026.5.6, fix build
Date: Mon, 03 Aug 2026 22:41:53 +0000
Message-ID: <548752.rc3708166155@nixpkgs.nixlore.dev>
In-Reply-To: <548752.patch.31d3aa23ac67@nixpkgs.nixlore.dev>
References: <548752@nixpkgs.nixlore.dev> <548752.patch.31d3aa23ac67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548752#discussion_r3708166155
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -189,7 +189,7 @@ let
>  
>      outputHash =
>        {
> -        "aarch64-linux" = "sha256-41xZEfLul92vJATZqyVnd7Pp++NzLL/u8NeJJPHpXrw=";
> +        "aarch64-linux" = "sha256-ZdfDKrrcVpNImY8cYa9CPEwI7tuaoPn3kM6MXGGio2U=";
>          "x86_64-linux" = "sha256-p6xjAinU2Isl/uYgoJuacqHN7jBnbWam40J6AQudbtQ=";

This doesn't need updating?
