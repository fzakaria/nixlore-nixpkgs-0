From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Thu, 09 Oct 2025 18:08:21 +0000
Message-ID: <448928.rc2417579317@nixpkgs.nixlore.dev>
In-Reply-To: <448928.patch.4e10cdbaa495@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev> <448928.patch.4e10cdbaa495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#discussion_r2417579317
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -2,64 +2,105 @@
> [...]
> +    SDL2_image
> +    SDL2_ttf
> +    SDL2_gfx
>      fontconfig
>      libzip
>      zip
>      zlib
> +    glm

Also sort this whole list, please.
