From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.6.7 -> 4.7.1
Date: Mon, 23 Mar 2026 09:47:01 +0000
Message-ID: <501377.rc2973932568@nixpkgs.nixlore.dev>
In-Reply-To: <501377.patch.faeba3b8f45e@nixpkgs.nixlore.dev>
References: <501377@nixpkgs.nixlore.dev> <501377.patch.faeba3b8f45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501377#discussion_r2973932568
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -71,13 +68,13 @@ let
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "noctalia-shell";
> -  version = "4.6.7";
> +  version = "4.7.0";

[4.7.1](https://github.com/noctalia-dev/noctalia-shell/releases/tag/v4.7.1) released. Hash `sha256-h5jMVGjgrfVPufMG3AMj/HGfU/EqU/4WEK7HCKhMN2E=`.
