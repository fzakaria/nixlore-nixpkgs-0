From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.starlette: 0.47.2 -> 0.48.0
Date: Thu, 06 Nov 2025 01:31:03 +0000
Message-ID: <446799.rc2496719958@nixpkgs.nixlore.dev>
In-Reply-To: <446799.patch.202dba105086@nixpkgs.nixlore.dev>
References: <446799@nixpkgs.nixlore.dev> <446799.patch.202dba105086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446799#discussion_r2496719958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -28,7 +28,7 @@
>  
>  buildPythonPackage rec {
>    pname = "starlette";
> -  version = "0.47.2";
> +  version = "0.48.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
