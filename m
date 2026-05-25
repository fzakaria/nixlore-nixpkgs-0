From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Mon, 25 May 2026 22:56:25 +0000
Message-ID: <512485.rc3300228284@nixpkgs.nixlore.dev>
In-Reply-To: <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev> <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#discussion_r3300228284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
> @@ -29,16 +29,17 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dracut";
> -  version = "059";
> +  version = "110";

```suggestion
  version = "111";
```
