From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Tue, 05 Aug 2025 05:18:51 +0000
Message-ID: <431013.rc2253132981@nixpkgs.nixlore.dev>
In-Reply-To: <431013.rc2252541336@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.rc2252541336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2253132981
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
> @@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Compiler for the Gren programming language";
> +    description = "A programming language for simple and correct applications";

Good catch.
