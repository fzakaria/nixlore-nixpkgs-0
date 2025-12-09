From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-csp: 0.2.7.0 -> 0.2.7.1
Date: Tue, 09 Dec 2025 11:41:42 +0000
Message-ID: <467509.rc2602287088@nixpkgs.nixlore.dev>
In-Reply-To: <467509.rc2585615185@nixpkgs.nixlore.dev>
References: <467509@nixpkgs.nixlore.dev> <467509.rc2585615185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467509#discussion_r2602287088
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -751687,8 +751687,8 @@ self: {
>      }:
>      mkDerivation {
>        pname = "yesod-csp";
> -      version = "0.2.7.0";
> -      sha256 = "0862yma4yyxgwyvlh4c142l6fm2gjdh00p21vxzfkmf5d0bddjc1";
> +      version = "0.2.7.1";
> +      sha256 = "0m85kyh0nfn1c8cjrzanvikg1ihw5q15b8yic4b87chaw1za69dn";

The update should now be in the target branch - can you rebase?
