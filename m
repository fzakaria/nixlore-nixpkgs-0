From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 11:36:14 +0000
Message-ID: <497516.rc2899562685@nixpkgs.nixlore.dev>
In-Reply-To: <497516.rc2899523870@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.rc2899523870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899562685
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,86 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

ok, never heart about that. Thanks for the information
