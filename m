From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clearly-u: rename from clearlyU
Date: Sun, 08 Feb 2026 22:43:27 +0000
Message-ID: <488305.rc2779988549@nixpkgs.nixlore.dev>
In-Reply-To: <488305@nixpkgs.nixlore.dev>
References: <488305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488305#discussion_r2779988549
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clearlyu/package.nix b/pkgs/by-name/cl/clearlyu/package.nix
> @@ -8,7 +8,7 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "clearlyU";
> +  pname = "clearlyu";

Without capitalisation it needs a dash.
