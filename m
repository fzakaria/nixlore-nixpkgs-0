From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 13:45:33 +0000
Message-ID: <432632.rc2266826389@nixpkgs.nixlore.dev>
In-Reply-To: <432632.rc2266717433@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.rc2266717433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266826389
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  rustPlatform,
> +  jupyter,
> +  cmake,
> +  pkg-config,
> +  openssl,
> +  zlib,
> +  zeromq,
> +}:

done
