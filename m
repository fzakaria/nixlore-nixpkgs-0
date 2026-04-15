From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Release 25.11] dolibarr: mark as insecure
Date: Wed, 15 Apr 2026 23:29:48 +0000
Message-ID: <510438.rc3089980060@nixpkgs.nixlore.dev>
In-Reply-To: <510438.rc3089970704@nixpkgs.nixlore.dev>
References: <510438@nixpkgs.nixlore.dev> <510438.rc3089970704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510438#discussion_r3089980060
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dolibarr";
> -  version = "22.0.4";
> +  version = "22.0.5";

Thought I removed that... This release doesn't exist.
