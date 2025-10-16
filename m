From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ubase: Init at 0.20
Date: Thu, 16 Oct 2025 12:59:06 +0000
Message-ID: <451932.rc2435820842@nixpkgs.nixlore.dev>
In-Reply-To: <451932.rc2435758967@nixpkgs.nixlore.dev>
References: <451932@nixpkgs.nixlore.dev> <451932.rc2435758967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451932#discussion_r2435820842
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ubase/default.nix b/pkgs/development/ocaml-modules/ubase/default.nix
> @@ -0,0 +1,30 @@
> +{
> +  buildDunePackage,
> +  fetchFromGitHub,
> +  ocaml,

I made the changes
