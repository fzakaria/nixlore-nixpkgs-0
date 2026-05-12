From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedo: init at 1.1.31
Date: Tue, 12 May 2026 00:12:01 +0000
Message-ID: <498901.rc3222903144@nixpkgs.nixlore.dev>
In-Reply-To: <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev> <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901#discussion_r3222903144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedo/package.nix b/pkgs/by-name/fe/feedo/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchCrate,
> +  rustPlatform,
> +  writableTmpDirAsHomeHook,
> +  ...

```suggestion
```
