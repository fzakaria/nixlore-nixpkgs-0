From: "valyntyler" <valyntyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Sat, 03 Jan 2026 02:17:48 +0000
Message-ID: <473362.rc2658652631@nixpkgs.nixlore.dev>
In-Reply-To: <473362.rc2651724503@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.rc2651724503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2658652631
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

Thanks for letting me know!
