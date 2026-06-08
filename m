From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunibreak: 6.1 -> 7_0
Date: Mon, 08 Jun 2026 15:01:45 +0000
Message-ID: <508627.rc3374240836@nixpkgs.nixlore.dev>
In-Reply-To: <508627.patch.52b2948ee895@nixpkgs.nixlore.dev>
References: <508627@nixpkgs.nixlore.dev> <508627.patch.52b2948ee895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508627#discussion_r3374240836
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libunibreak";
> -  version = "6.1";
> +  version = "7_0";

```suggestion
  version = "7.0";
```
