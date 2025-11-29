From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-filer: 3.3.3 -> 3.4.1
Date: Sat, 29 Nov 2025 19:31:57 +0000
Message-ID: <466305.rc2573154743@nixpkgs.nixlore.dev>
In-Reply-To: <466305.patch.ec479bf5ec4c@nixpkgs.nixlore.dev>
References: <466305@nixpkgs.nixlore.dev> <466305.patch.ec479bf5ec4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466305#discussion_r2573154743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-filer";
> -  version = "3.3.3";
> +  version = "3.4.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
