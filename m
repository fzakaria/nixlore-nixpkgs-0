From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configargparse: 1.7.1 -> 1.7.2.dev0
Date: Sun, 21 Sep 2025 19:03:32 +0000
Message-ID: <438357.rc2366351361@nixpkgs.nixlore.dev>
In-Reply-To: <438357.patch.b85fdf70c1ae@nixpkgs.nixlore.dev>
References: <438357@nixpkgs.nixlore.dev> <438357.patch.b85fdf70c1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438357#discussion_r2366351361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "configargparse";
> -  version = "1.7.1";
> +  version = "1.7.2.dev0";

Test release with the comment:

> Test the release process
