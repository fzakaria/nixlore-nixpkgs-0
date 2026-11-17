From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.55.0 -> 1.57.0
Date: Tue, 17 Nov 2026 10:24:45 +0000
Message-ID: <578652.rc4598251840@nixpkgs.nixlore.dev>
In-Reply-To: <578652.rc4587944717@nixpkgs.nixlore.dev>
References: <578652@nixpkgs.nixlore.dev> <578652.rc4587944717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578652#discussion_r4598251840
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -33,16 +29,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "goose-cli";
> -  version = "1.55.0";
> +  version = "1.57.0";

Pushed to https://github.com/NixOS/nixpkgs/pull/589446
