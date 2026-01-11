From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 4.2.0 -> 4.3.0
Date: Sun, 11 Jan 2026 15:31:09 +0000
Message-ID: <479009.rc2679738419@nixpkgs.nixlore.dev>
In-Reply-To: <479009.patch.c660bdb273d2@nixpkgs.nixlore.dev>
References: <479009@nixpkgs.nixlore.dev> <479009.patch.c660bdb273d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479009#discussion_r2679738419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "xmlschema";
> -  version = "4.2.0";
> +  version = "4.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
