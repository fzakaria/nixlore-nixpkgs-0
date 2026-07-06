From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart_0_15: configure `openssl` installation
Date: Mon, 06 Jul 2026 22:16:31 +0000
Message-ID: <539072.rc3532372000@nixpkgs.nixlore.dev>
In-Reply-To: <539072.patch.259ab3bab9cb@nixpkgs.nixlore.dev>
References: <539072@nixpkgs.nixlore.dev> <539072.patch.259ab3bab9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539072#discussion_r3532372000
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
> @@ -215,6 +218,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        oddlama
>        pandapip1
>        norpol
> +      debtquity

Ideally would be a separate commit
