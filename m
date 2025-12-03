From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.json5: 0.12.0 -> 0.12.1
Date: Wed, 03 Dec 2025 20:13:32 +0000
Message-ID: <433485.rc2586476757@nixpkgs.nixlore.dev>
In-Reply-To: <433485.patch.55e2601361a9@nixpkgs.nixlore.dev>
References: <433485@nixpkgs.nixlore.dev> <433485.patch.55e2601361a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433485#discussion_r2586476757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "json5";
> -  version = "0.12.0";
> +  version = "0.12.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
