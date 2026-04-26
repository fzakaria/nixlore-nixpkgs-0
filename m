From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authlib: 1.6.9 -> 1.7.0
Date: Sun, 26 Apr 2026 11:51:39 +0000
Message-ID: <513635.rc3143429981@nixpkgs.nixlore.dev>
In-Reply-To: <513635.patch.298867e5ee63@nixpkgs.nixlore.dev>
References: <513635@nixpkgs.nixlore.dev> <513635.patch.298867e5ee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513635#discussion_r3143429981
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "lepture";
>      repo = "authlib";
>      tag = "v${version}";
> -    hash = "sha256-9H9DF3LmxzUv0M0fxYh6FLtdAA9FgRklceMlGdjlp+g=";
> +    hash = "sha256-ynT8Th1HSARNXG8qV9rxAmoBUVYb+RfenZLy11I4SNc=";

I get `sha256-vy1IOhwLkETSLSSHCWEgDOq79eZW+qEU9CJOHFMrBWE=` here.
