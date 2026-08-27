From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pitchfork: init at 2.23.0
Date: Thu, 27 Aug 2026 13:51:23 +0000
Message-ID: <551924.rc3872353386@nixpkgs.nixlore.dev>
In-Reply-To: <551924.patch.906422d7dc6c@nixpkgs.nixlore.dev>
References: <551924@nixpkgs.nixlore.dev> <551924.patch.906422d7dc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551924#discussion_r3872353386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  fetchFromGitHub,
> +  fetchPnpmDeps,
> +  nodejs,
> +  pnpm_10,
> +  pnpmConfigHook,
> +  rustPlatform,
> +  stdenv,
> +  ...

```suggestion
```
