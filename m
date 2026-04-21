From: "Smayzy" <Smayzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Tue, 21 Apr 2026 19:04:44 +0000
Message-ID: <511478.rc3119741789@nixpkgs.nixlore.dev>
In-Reply-To: <511478.rc3107113843@nixpkgs.nixlore.dev>
References: <511478@nixpkgs.nixlore.dev> <511478.rc3107113843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511478#discussion_r3119741789
X-GitHub-Login: Smayzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

Updated as requested, thanks.
