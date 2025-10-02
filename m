From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.cfn-lint: 1.38.3 -> 1.39.1
Date: Thu, 02 Oct 2025 17:13:16 +0000
Message-ID: <446735.rc2399520024@nixpkgs.nixlore.dev>
In-Reply-To: <446735.patch.34115c432fe4@nixpkgs.nixlore.dev>
References: <446735@nixpkgs.nixlore.dev> <446735.patch.34115c432fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446735#discussion_r2399520024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "cfn-lint";
> -  version = "1.38.3";
> +  version = "1.39.1";

```suggestion
  version = "1.40.0";
```
