From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: R2025_04_04 -> 20250807
Date: Sun, 17 Aug 2025 23:22:06 +0000
Message-ID: <433647.rc2281058345@nixpkgs.nixlore.dev>
In-Reply-To: <433647.rc2280321073@nixpkgs.nixlore.dev>
References: <433647@nixpkgs.nixlore.dev> <433647.rc2280321073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433647#discussion_r2281058345
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "acpica-tools";
> -  version = "R2025_04_04";
> +  version = "20250807";

I've verified that it is intended.
