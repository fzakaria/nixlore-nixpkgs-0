From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeskeyfind: update homepage to archive.org
Date: Sat, 14 Nov 2026 15:36:14 +0000
Message-ID: <586669.rc4574353694@nixpkgs.nixlore.dev>
In-Reply-To: <586669.rc4574157904@nixpkgs.nixlore.dev>
References: <586669@nixpkgs.nixlore.dev> <586669.rc4574157904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586669#discussion_r4574353694
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeskeyfind/package.nix b/pkgs/by-name/ae/aeskeyfind/package.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Locates 128-bit and 256-bit AES keys in a captured memory image";
>      mainProgram = "aeskeyfind";
> -    homepage = "https://citp.princeton.edu/our-work/memory/";
> +    homepage = "https://web.archive.org/web/20260828170444/https://citp.princeton.edu/our-work/memory/";

I must have checked the wrong page when I approved this.
This looks like the first capture that has the original page
https://web.archive.org/web/20250206021520/https://citp.princeton.edu/our-work/memory/
