From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newelle: fix browser and mcp
Date: Sun, 09 Aug 2026 01:16:00 +0000
Message-ID: <542807.rc3742200667@nixpkgs.nixlore.dev>
In-Reply-To: <542807.patch.09cfdac38e02@nixpkgs.nixlore.dev>
References: <542807@nixpkgs.nixlore.dev> <542807.patch.09cfdac38e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542807#discussion_r3742200667
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  librsvg,

This is unused.

```suggestion
```
