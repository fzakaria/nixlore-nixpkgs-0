From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Sun, 23 Aug 2026 12:26:31 +0000
Message-ID: <555729.rc3838491089@nixpkgs.nixlore.dev>
In-Reply-To: <555729.patch.d251914e2366@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev> <555729.patch.d251914e2366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#discussion_r3838491089
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
> @@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
>                inherit (pkgs)
>                  prettier
>                  corepack
> -                katex

#555719
