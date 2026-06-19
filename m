From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gokapi: build more consistent with upstream
Date: Fri, 19 Jun 2026 11:54:46 +0000
Message-ID: <527509.rc3442294829@nixpkgs.nixlore.dev>
In-Reply-To: <527509.patch.af93b497cd48@nixpkgs.nixlore.dev>
References: <527509@nixpkgs.nixlore.dev> <527509.patch.af93b497cd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527509#discussion_r3442294829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
> @@ -24,21 +24,11 @@ buildGoModule (finalAttrs: {
>  
>    patches = [ ];

```suggestion
```
