From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.selectolax: 0.4.10 -> 0.4.11
Date: Sat, 18 Jul 2026 10:58:26 +0000
Message-ID: <543070.rc3608217660@nixpkgs.nixlore.dev>
In-Reply-To: <543070.patch.c438dab486b9@nixpkgs.nixlore.dev>
References: <543070@nixpkgs.nixlore.dev> <543070.patch.c438dab486b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543070#discussion_r3608217660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lexbor";
> -  version = "3.0.0-unstable-2026-05-26";
> +  version = "3.0.0-unstable-2026-07-15-07";

```suggestion
  version = "3.0.0-unstable-2026-07-15";
```
