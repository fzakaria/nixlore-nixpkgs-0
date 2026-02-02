From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.21.0 -> 0.22.0-unstable-2025-12-05
Date: Mon, 02 Feb 2026 11:10:10 +0000
Message-ID: <468140.rc2753808780@nixpkgs.nixlore.dev>
In-Reply-To: <468140.rc2753348063@nixpkgs.nixlore.dev>
References: <468140@nixpkgs.nixlore.dev> <468140.rc2753348063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468140#discussion_r2753808780
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -17,12 +17,13 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "lychee";
> -  version = "0.21.0";
> +  version = "0.22.0";

Oh, sorry for not properly RTFM :sweat_smile:
