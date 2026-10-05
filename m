From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.74.0 -> 0.79.0
Date: Mon, 05 Oct 2026 16:23:58 +0000
Message-ID: <564268.rc4186275544@nixpkgs.nixlore.dev>
In-Reply-To: <564268.patch.d1618fc6b467@nixpkgs.nixlore.dev>
References: <564268@nixpkgs.nixlore.dev> <564268.patch.d1618fc6b467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564268#discussion_r4186275544
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -15,17 +15,17 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "nono";
> -  version = "0.74.0";
> +  version = "0.78.0";

In the meantime https://github.com/nolabs-ai/nono/releases/tag/v0.79.0 was already released.
