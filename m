From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 21:24:26 +0000
Message-ID: <433154.rc2356825922@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356731338@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356731338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356825922
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
> @@ -0,0 +1,27 @@
> +[package]
> +name = "nixos-init"
> +version = "0.1.0"
> +edition = "2024"

The ones I know about don't: chroot-realpath, make-initrd-ng, switch-to-configuration-ng
