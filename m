From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 4.15.4 -> 4.16.0
Date: Wed, 22 Oct 2025 13:03:22 +0000
Message-ID: <450968.rc2452026575@nixpkgs.nixlore.dev>
In-Reply-To: <450968.patch.d41fe6300e93@nixpkgs.nixlore.dev>
References: <450968@nixpkgs.nixlore.dev> <450968.patch.d41fe6300e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450968#discussion_r2452026575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>        keksgesicht
>        xaverdh
>        XBagon
> +      wetisobe

Maybe we should clean up some inactive maintainers
