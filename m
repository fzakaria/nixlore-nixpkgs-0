From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hacking: 7.0.0 -> 8.0.0
Date: Wed, 12 Nov 2025 17:22:29 +0000
Message-ID: <460859.rc2519173981@nixpkgs.nixlore.dev>
In-Reply-To: <460859.patch.fe659a050199@nixpkgs.nixlore.dev>
References: <460859@nixpkgs.nixlore.dev> <460859.patch.fe659a050199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460859#discussion_r2519173981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "hacking";
> -  version = "7.0.0";
> +  version = "8.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
