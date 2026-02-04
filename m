From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse_cli: init at 1.16.4
Date: Wed, 04 Feb 2026 15:36:50 +0000
Message-ID: <475017.rc2764635708@nixpkgs.nixlore.dev>
In-Reply-To: <475017.patch.715e1b2e1aa8@nixpkgs.nixlore.dev>
References: <475017@nixpkgs.nixlore.dev> <475017.patch.715e1b2e1aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475017#discussion_r2764635708
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  openssl,
> +  libnl,
> +  zstd,
> +  libusb1,
> +  pkg-config,
> +  pkgconf,

```suggestion
```
