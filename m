From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop: correct homepage
Date: Fri, 02 Jan 2026 08:27:22 +0000
Message-ID: <476084.rc2657056738@nixpkgs.nixlore.dev>
In-Reply-To: <476084.patch.f9d42b00249e@nixpkgs.nixlore.dev>
References: <476084@nixpkgs.nixlore.dev> <476084.patch.f9d42b00249e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476084#discussion_r2657056738
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
> @@ -42,7 +42,7 @@ let
>  
>    meta = {
>      description = "Hierarchical note taking application with focus on building large personal knowledge bases";
> -    homepage = "https://github.com/TriliumNext/Notes";
> +    homepage = "https://github.com/TriliumNext/Trilium";

We also have an official website: https://triliumnotes.org
I think it's better to use that instead of the GitHub repo.
