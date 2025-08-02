From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtgreet: 2.0.3.95 -> 2.0.4
Date: Sat, 02 Aug 2025 15:11:34 +0000
Message-ID: <428664.rc2249276803@nixpkgs.nixlore.dev>
In-Reply-To: <428664.rc2233877663@nixpkgs.nixlore.dev>
References: <428664@nixpkgs.nixlore.dev> <428664.rc2233877663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428664#discussion_r2249276803
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
> @@ -17,7 +17,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "qtgreet";
> -  version = "2.0.3.95";
> +  version = "2.0.4";

Indeed, both point to the same commit, as 2.0.3.95 was a release candidate for 2.0.4.
