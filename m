From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byzanz: fix version, homepage
Date: Wed, 29 Jul 2026 09:53:51 +0000
Message-ID: <546483.rc3673014952@nixpkgs.nixlore.dev>
In-Reply-To: <546483.patch.9aed7d3f7f90@nixpkgs.nixlore.dev>
References: <546483@nixpkgs.nixlore.dev> <546483.patch.9aed7d3f7f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546483#discussion_r3673014952
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation {
>  
>    meta = {
>      description = "Tool to record a running X desktop to an animation suitable for presentation in a web browser";
> -    homepage = "https://github.com/GNOME/byzanz";
> +    homepage = "https://gitlab.gnome.org/Archive/byzanz";

Maybe it's time to drop it, then 😅
