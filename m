From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.e3-testsuite: 27.2 -> 26.0
Date: Sat, 13 Sep 2025 20:13:09 +0000
Message-ID: <435867.rc2346931049@nixpkgs.nixlore.dev>
In-Reply-To: <435867.patch.faca675afa55@nixpkgs.nixlore.dev>
References: <435867@nixpkgs.nixlore.dev> <435867.patch.faca675afa55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435867#discussion_r2346931049
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-testsuite/default.nix b/pkgs/development/python-modules/e3-testsuite/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "e3-testsuite";
> -  version = "27.2";
> +  version = "26.0";

Downgrade?
