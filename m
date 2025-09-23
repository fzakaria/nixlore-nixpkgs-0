From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-datalake-store: 1.0.0 -> 0.5.0
Date: Tue, 23 Sep 2025 10:34:03 +0000
Message-ID: <436444.rc2371863961@nixpkgs.nixlore.dev>
In-Reply-To: <436444.patch.089968f00a97@nixpkgs.nixlore.dev>
References: <436444@nixpkgs.nixlore.dev> <436444.patch.089968f00a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436444#discussion_r2371863961
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix b/pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix
> @@ -10,13 +10,13 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-mgmt-datalake-store";
> -  version = "1.0.0";
> +  version = "0.5.0";

Downgrade?
