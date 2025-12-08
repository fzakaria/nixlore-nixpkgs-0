From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyomo: 6.9.4 -> 6.9.5
Date: Mon, 08 Dec 2025 04:37:13 +0000
Message-ID: <454906.rc2597010218@nixpkgs.nixlore.dev>
In-Reply-To: <454906.patch.6d58236faa30@nixpkgs.nixlore.dev>
References: <454906@nixpkgs.nixlore.dev> <454906.patch.6d58236faa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454906#discussion_r2597010218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyomo";
> -  version = "6.9.4";
> +  version = "6.9.5";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
```
