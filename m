From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 10.6.0 -> 10.7.0
Date: Sun, 07 Dec 2025 18:49:40 +0000
Message-ID: <462586.rc2596515597@nixpkgs.nixlore.dev>
In-Reply-To: <462586.rc2596448448@nixpkgs.nixlore.dev>
References: <462586@nixpkgs.nixlore.dev> <462586.rc2596448448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462586#discussion_r2596515597
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -33,13 +33,13 @@ let
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "taterclient-ddnet";
> -  version = "10.6.0";
> +  version = "10.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "sjrc6";
>      repo = "taterclient-ddnet";

Thank you!
