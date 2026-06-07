From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.62.1 -> 2.62.3
Date: Sun, 07 Jun 2026 22:18:31 +0000
Message-ID: <524318.rc3370175845@nixpkgs.nixlore.dev>
In-Reply-To: <524318.patch.37928491dffc@nixpkgs.nixlore.dev>
References: <524318@nixpkgs.nixlore.dev> <524318.patch.37928491dffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524318#discussion_r3370175845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
> @@ -50,7 +50,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "librsvg";
> -  version = "2.62.1";
> +  version = "2.62.2";

```suggestion
  version = "2.62.3";
```
