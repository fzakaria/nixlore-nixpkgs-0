From: "vimlinuz" <vimlinuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {maintainers, mdwatch, nightdiamond-cursors}: update vimlinuz username
Date: Wed, 18 Mar 2026 19:24:32 +0000
Message-ID: <499817.rc2955728060@nixpkgs.nixlore.dev>
In-Reply-To: <499817.rc2955630685@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev> <499817.rc2955630685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817#discussion_r2955728060
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
> @@ -26,8 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    meta = {
>      description = "Simple CLI tool to live-preview Markdown files in your browser";
> -    homepage = "https://github.com/santoshxshrestha/mdwatch";
> -    changelog = "https://github.com/santoshxshrestha/mdwatch/releases/tag/${finalAttrs.src.tag}";
> +    homepage = "https://github.com/vimlinuz/mdwatch";
> +    changelog = "https://github.com/vimlinuz/mdwatch/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ x123 ];

it was the x123 who first added this package and later when I was searching after changing my name I found out that there was a package sourced from my account so I fixed the name
