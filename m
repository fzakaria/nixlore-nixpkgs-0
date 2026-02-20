From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: 0.2.9 -> 0.3.0
Date: Fri, 20 Feb 2026 00:33:28 +0000
Message-ID: <485067.rc2830804678@nixpkgs.nixlore.dev>
In-Reply-To: <485067.patch.389d1a8463a7@nixpkgs.nixlore.dev>
References: <485067@nixpkgs.nixlore.dev> <485067.patch.389d1a8463a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485067#discussion_r2830804678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -47,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm';
>      fetcherVersion = 1;
> -    hash = "sha256-SdqeTYRH60CyU522+nBo0uCDnzxDP48eWBAtGTL/pqg=";
> +    hash = "sha256-A8YgDsql9t+HpAdBmepi++1Op0qtiRtnT71YneEE4vo=";

this also requires updating the hash
