From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-linear-attention: 0.5.1 -> 0.5.2
Date: Tue, 04 Aug 2026 19:34:02 +0000
Message-ID: <548719.rc3715600880@nixpkgs.nixlore.dev>
In-Reply-To: <548719.patch.a1ac309c6641@nixpkgs.nixlore.dev>
References: <548719@nixpkgs.nixlore.dev> <548719.patch.a1ac309c6641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548719#discussion_r3715600880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "flash-linear-attention";
> -  version = "0.5.1";
> +  version = "0.5.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
```

Can be removed.
