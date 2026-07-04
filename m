From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunkit: 1.2.2 -> 1.3.2
Date: Sat, 04 Jul 2026 03:35:12 +0000
Message-ID: <537958.rc3522498660@nixpkgs.nixlore.dev>
In-Reply-To: <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
References: <537958@nixpkgs.nixlore.dev> <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537958#discussion_r3522498660
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -14,18 +14,18 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "krunkit";
> -  version = "1.2.2";
> +  version = "1.3.1";

(idea, non-blocking) they just posted 1.3.2 so you may want to pick it up instead.
