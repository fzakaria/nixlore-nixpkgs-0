From: "d18g" <d18g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sat, 13 Jun 2026 18:35:14 +0000
Message-ID: <531031.rc3408412256@nixpkgs.nixlore.dev>
In-Reply-To: <531031.rc3404983874@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.rc3404983874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3408412256
X-GitHub-Login: d18g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,4 +1,5 @@
> -{ pkgs, ... }: {
> +{ pkgs, ... }:
> +{

Reverted
