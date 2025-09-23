From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymatreader: 1.0.0 -> 1.3.1.dev0
Date: Tue, 23 Sep 2025 10:34:30 +0000
Message-ID: <436450.rc2371865069@nixpkgs.nixlore.dev>
In-Reply-To: <436450.patch.e2f1f8aab0e0@nixpkgs.nixlore.dev>
References: <436450@nixpkgs.nixlore.dev> <436450.patch.e2f1f8aab0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436450#discussion_r2371865069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatreader/default.nix b/pkgs/development/python-modules/pymatreader/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pymatreader";
> -  version = "1.0.0";
> +  version = "1.1.0.dev0";

Pre-release?
