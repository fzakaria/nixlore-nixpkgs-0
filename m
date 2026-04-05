From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: 1.1.47 -> 1.1.56
Date: Sun, 05 Apr 2026 04:45:31 +0000
Message-ID: <486214.rc3036401659@nixpkgs.nixlore.dev>
In-Reply-To: <486214.patch.bb63ef984caa@nixpkgs.nixlore.dev>
References: <486214@nixpkgs.nixlore.dev> <486214.patch.bb63ef984caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486214#discussion_r3036401659
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
> @@ -36,12 +36,12 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "glamoroustoolkit";
> -  version = "1.1.47";
> +  version = "1.1.56";

could you bump to [v1.1.58](https://github.com/feenkcom/gtoolkit-vm/releases/tag/v1.1.58)?
