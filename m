From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: 20260408 -> 20260930
Date: Fri, 09 Oct 2026 21:58:51 +0000
Message-ID: <568772.rc4234877371@nixpkgs.nixlore.dev>
In-Reply-To: <568772.patch.81b45544703c@nixpkgs.nixlore.dev>
References: <568772@nixpkgs.nixlore.dev> <568772.patch.81b45544703c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568772#discussion_r4234877371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
> @@ -9,16 +9,16 @@
> [...]
> +    owner = "open-acpica";
>      repo = "acpica";
>      tag = finalAttrs.version;
> -    hash = "sha256-m6xugPmjwa/67IB8GiOd0Rasfry/vMbX0lC6OIEbyvU=";
> +    hash = "sha256-sUSikZrofGXMjiYG/5/bQCbtT9uSvM/0eeawZrLrm5M=";
>    };
>  
>    nativeBuildInputs = [

Please update the meta.homepage
