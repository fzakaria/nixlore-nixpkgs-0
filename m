From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: init at 5.0.1
Date: Sat, 03 Jan 2026 10:54:29 +0000
Message-ID: <476546.rc2658859885@nixpkgs.nixlore.dev>
In-Reply-To: <476546.patch.c52c9e05baa7@nixpkgs.nixlore.dev>
References: <476546@nixpkgs.nixlore.dev> <476546.patch.c52c9e05baa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476546#discussion_r2658859885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +  autoPatchelfHook,
> +  upx,
> +  gcc,
> +  ...

```suggestion
```
