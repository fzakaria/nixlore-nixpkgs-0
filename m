From: "motheki" <motheki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eas-cli: 16.28.0 -> 16.31.0
Date: Wed, 04 Feb 2026 03:55:24 +0000
Message-ID: <485247.rc2762051756@nixpkgs.nixlore.dev>
In-Reply-To: <485247.rc2751299249@nixpkgs.nixlore.dev>
References: <485247@nixpkgs.nixlore.dev> <485247.rc2751299249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485247#discussion_r2762051756
X-GitHub-Login: motheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -10,18 +10,18 @@
>  }:
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "eas-cli";
> -  version = "16.28.0";
> +  version = "16.31.0";

Hey @FelixLusseau I modified the branch name to reflect the version change. Sorry to move the pr to a new place but the change is here: https://github.com/NixOS/nixpkgs/pull/486814
