From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-data: 0.38.20231116 -> 0-unstable-2026-10-08
Date: Sat, 03 Oct 2026 17:14:22 +0000
Message-ID: <567367.rc4174085101@nixpkgs.nixlore.dev>
In-Reply-To: <567367.patch.a541b0feb7c3@nixpkgs.nixlore.dev>
References: <567367@nixpkgs.nixlore.dev> <567367.patch.a541b0feb7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567367#discussion_r4174085101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-data/package.nix b/pkgs/by-name/ri/rime-data/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "rime-data";
> -  version = "0.38.20231116";
> +  version = "0-unstable-20260925";

```suggestion
  version = "0-unstable-2026-09-25";
```
