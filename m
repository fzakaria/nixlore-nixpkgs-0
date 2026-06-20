From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.joserfc: 1.6.1 -> 1.6.9
Date: Sat, 20 Jun 2026 01:42:16 +0000
Message-ID: <517993.rc3445211990@nixpkgs.nixlore.dev>
In-Reply-To: <517993.patch.75f331ec360b@nixpkgs.nixlore.dev>
References: <517993@nixpkgs.nixlore.dev> <517993.patch.75f331ec360b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517993#discussion_r3445211990
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
> @@ -16,14 +16,14 @@
>  
>  buildPythonPackage rec {
>    pname = "joserfc";
> -  version = "1.6.1";
> +  version = "1.6.5";

```suggestion
  version = "1.6.9";
```
