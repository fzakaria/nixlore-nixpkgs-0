From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exo: 1.0.69 -> 1.0.70
Date: Fri, 17 Apr 2026 22:06:40 +0000
Message-ID: <511016.rc3103547326@nixpkgs.nixlore.dev>
In-Reply-To: <511016.patch.f803141a64c3@nixpkgs.nixlore.dev>
References: <511016@nixpkgs.nixlore.dev> <511016.patch.f803141a64c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511016#discussion_r3103547326
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -188,6 +148,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        tinygrad
>        tomlkit
>        transformers
> +      transformers

Dup.
