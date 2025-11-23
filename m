From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pev,readpe}: pev 0-unstable-2020-05-23 -> readpe 0.85.1
Date: Sun, 23 Nov 2025 03:56:01 +0000
Message-ID: <455657.rc2553753437@nixpkgs.nixlore.dev>
In-Reply-To: <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
References: <455657@nixpkgs.nixlore.dev> <455657.patch.f5193f22702c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455657#discussion_r2553753437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
> @@ -4,16 +4,18 @@
> [...]
> -    repo = "pev";
> -    rev = "beec2b4f09585fea919ed41ce466dee06be0b6bf";
> -    hash = "sha256-HrMbk9YbuqkoBBM7+rfXpqVEnd1rDl2rMePdcfU1WDg=";
> +    owner = "mentebinaria";
> +    repo = "readpe";
> +    rev = version;
> +    hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
>      fetchSubmodules = true;

```suggestion
```
What submodules?

https://github.com/mentebinaria/readpe/
