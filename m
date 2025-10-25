From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosmtplib: 4.0.2 -> 5.0.0
Date: Sat, 25 Oct 2025 20:26:40 +0000
Message-ID: <455632.rc2463025102@nixpkgs.nixlore.dev>
In-Reply-To: <455632.patch.637e1202a041@nixpkgs.nixlore.dev>
References: <455632@nixpkgs.nixlore.dev> <455632.patch.637e1202a041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455632#discussion_r2463025102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiosmtplib";
> -  version = "4.0.2";
> +  version = "5.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
```
