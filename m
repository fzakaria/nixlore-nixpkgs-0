From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwpe: init at 1.6.3
Date: Thu, 23 Jul 2026 21:09:40 +0000
Message-ID: <530667.rc3641407047@nixpkgs.nixlore.dev>
In-Reply-To: <530667.patch.6b1154e9c1b9@nixpkgs.nixlore.dev>
References: <530667@nixpkgs.nixlore.dev> <530667.patch.6b1154e9c1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530667#discussion_r3641407047
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwpe/package.nix b/pkgs/by-name/xw/xwpe/package.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitea,

```suggestion
  fetchFromCodeberg,
```
