From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maturin: build as Python application/module
Date: Wed, 18 Nov 2026 02:45:14 +0000
Message-ID: <589291.rc4608577682@nixpkgs.nixlore.dev>
In-Reply-To: <589291.patch.db22d856283d@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev> <589291.patch.db22d856283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291#discussion_r4608577682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -59,6 +81,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    __structuredAttrs = true;

```suggestion
```
