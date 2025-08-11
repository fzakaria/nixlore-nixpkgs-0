From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bitstring: 4.1.1 -> 5.0.1
Date: Mon, 11 Aug 2025 16:40:47 +0000
Message-ID: <432808.rc2267396082@nixpkgs.nixlore.dev>
In-Reply-To: <432808.patch.c0da11b263b9@nixpkgs.nixlore.dev>
References: <432808@nixpkgs.nixlore.dev> <432808.patch.c0da11b263b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432808#discussion_r2267396082
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
> @@ -7,15 +7,15 @@
> [...]
>    duneVersion = "3";
>  
>    src = fetchFromGitHub {
>      owner = "xguerin";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-eO7/S9PoMybZPnQQ+q9qbqKpYO4Foc9OjW4uiwwNds8=";
> +    sha256 = "sha256-fJi/tXrN1lZljXRzVYRCAsqTkRQsUckBEj1qrt5rknI=";

The hash is wrong…
