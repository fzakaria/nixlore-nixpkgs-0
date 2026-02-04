From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 3.1.9 -> 3.3.0
Date: Wed, 04 Feb 2026 17:45:14 +0000
Message-ID: <486890.rc2765218764@nixpkgs.nixlore.dev>
In-Reply-To: <486890.rc2765203242@nixpkgs.nixlore.dev>
References: <486890@nixpkgs.nixlore.dev> <486890.rc2765203242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486890#discussion_r2765218764
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -13,7 +13,7 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "3.1.9";
> +  version = "3.3.0";

oddly enough I just run a local build and it seemed to have build without any issues
