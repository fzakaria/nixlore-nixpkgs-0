From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.4.1 -> 2.5.2
Date: Thu, 29 Jan 2026 15:43:24 +0000
Message-ID: <484507.rc2742294031@nixpkgs.nixlore.dev>
In-Reply-To: <484507.rc2734456223@nixpkgs.nixlore.dev>
References: <484507@nixpkgs.nixlore.dev> <484507.rc2734456223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484507#discussion_r2742294031
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -115,27 +115,27 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "immich";
> -  version = "2.4.1";
> +  version = "2.5.0";

https://github.com/immich-app/immich/releases/tag/v2.5.2 is out now
