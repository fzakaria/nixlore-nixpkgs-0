From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Sat, 15 Aug 2026 22:48:18 +0000
Message-ID: <545312.rc3790435990@nixpkgs.nixlore.dev>
In-Reply-To: <545312.rc3788588549@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev> <545312.rc3788588549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#discussion_r3790435990
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
> @@ -22,7 +23,7 @@
>  let
>    lean4 = stdenv.mkDerivation (finalAttrs: {
>      pname = "lean4";
> -    version = "4.30.0";
> +    version = "4.32.2";

Done!
