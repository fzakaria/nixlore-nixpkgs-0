From: "cootshk" <cootshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.17.0 -> 0.17.1
Date: Tue, 16 Sep 2025 00:35:21 +0000
Message-ID: <443301.rc2350391003@nixpkgs.nixlore.dev>
In-Reply-To: <443301.patch.8ca39647212a@nixpkgs.nixlore.dev>
References: <443301@nixpkgs.nixlore.dev> <443301.patch.8ca39647212a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443301#discussion_r2350391003
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -18,18 +18,18 @@
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "lux-cli";
>  
> -  version = "0.17.0";
> +  version = "0.17.1";
>  
>    src = fetchFromGitHub {
>      owner = "nvim-neorocks";

The GH org was renamed to [lumen-oss](https://github.com/lumen-oss).
