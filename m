From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Tue, 22 Jul 2025 12:20:30 +0000
Message-ID: <426511.rc2222344329@nixpkgs.nixlore.dev>
In-Reply-To: <426511.rc2220717702@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.rc2220717702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2222344329
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, cmake
> +, openssl
> +, pkg-config
> +,
> +}:

Requested changes applied.
