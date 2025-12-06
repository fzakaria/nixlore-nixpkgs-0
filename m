From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colorful: 0.5.7 -> 0.5.8
Date: Sat, 06 Dec 2025 20:29:32 +0000
Message-ID: <457711.rc2595426169@nixpkgs.nixlore.dev>
In-Reply-To: <457711.patch.c2216c762100@nixpkgs.nixlore.dev>
References: <457711@nixpkgs.nixlore.dev> <457711.patch.c2216c762100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457711#discussion_r2595426169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "colorful";
> -  version = "0.5.7";
> +  version = "0.5.8";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
