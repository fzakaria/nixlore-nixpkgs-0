From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.uvicorn: 0.35.0 -> 0.36.0, python313Packages.uvicorn-worker: 0.3.0 -> 0.4.0
Date: Thu, 06 Nov 2025 01:31:56 +0000
Message-ID: <444962.rc2496720930@nixpkgs.nixlore.dev>
In-Reply-To: <444962.patch.b32008b6e710@nixpkgs.nixlore.dev>
References: <444962@nixpkgs.nixlore.dev> <444962.patch.b32008b6e710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444962#discussion_r2496720930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "uvicorn";
> -  version = "0.35.0";
> +  version = "0.36.0";
>    disabled = pythonOlder "3.8";

```suggestion
```
