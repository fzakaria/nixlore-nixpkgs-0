From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conglomerate: fix version
Date: Wed, 29 Jul 2026 07:38:19 +0000
Message-ID: <546880.rc3672010342@nixpkgs.nixlore.dev>
In-Reply-To: <546880.patch.b3e5f2254a47@nixpkgs.nixlore.dev>
References: <546880@nixpkgs.nixlore.dev> <546880.patch.b3e5f2254a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546880#discussion_r3672010342
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conglomerate/package.nix b/pkgs/by-name/co/conglomerate/package.nix
> @@ -14,7 +14,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "conglomerate";
> -  version = "unstable-2023-01-19";
> +  version = "1.6.80-unstable-2023-01-18";

```suggestion
  version = "1.6.80-unstable-2023-01-19";
```
