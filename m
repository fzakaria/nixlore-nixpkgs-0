From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.18.1-unstable-2026-04-24 -> 0-unstable-2026-05-06
Date: Thu, 07 May 2026 11:41:48 +0000
Message-ID: <517574.rc3201134043@nixpkgs.nixlore.dev>
In-Reply-To: <517574.patch.0bdc42a739c7@nixpkgs.nixlore.dev>
References: <517574@nixpkgs.nixlore.dev> <517574.patch.0bdc42a739c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517574#discussion_r3201134043
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -13,13 +13,13 @@ let
>  
>    pname = "ghostel";
>  
> -  version = "0.18.1-unstable-2026-04-24";
> +  version = "0-unstable-2026-05-06";

The version format is changed due to new version of nix-update. It isn't a huge issue.
