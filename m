From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:15:14 +0000
Message-ID: <426763.rc2228966727@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228966727
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/proxy-hook-tests.nix b/pkgs/by-name/to/tor/proxy-hook-tests.nix
> @@ -0,0 +1,45 @@
> +{
> +  testers,
> +  fetchFromGitLab,
> +  fetchgit,
> +  fetchurl,
> +  fetchzip,
> +  tor,
> +  ...

```suggestion
```
