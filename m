From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gitpython: 3.1.46 -> 3.1.50
Date: Fri, 08 May 2026 15:10:52 +0000
Message-ID: <518027.rc3209564656@nixpkgs.nixlore.dev>
In-Reply-To: <518027.patch.883945231a38@nixpkgs.nixlore.dev>
References: <518027@nixpkgs.nixlore.dev> <518027.patch.883945231a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518027#discussion_r3209564656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "gitpython";
> -  version = "3.1.46";
> +  version = "3.1.49";

```suggestion
  version = "3.1.50";
```
