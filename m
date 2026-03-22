From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 2.0.4 -> 2.2.2
Date: Sun, 22 Mar 2026 18:12:52 +0000
Message-ID: <498027.rc2971866262@nixpkgs.nixlore.dev>
In-Reply-To: <498027.rc2908565912@nixpkgs.nixlore.dev>
References: <498027@nixpkgs.nixlore.dev> <498027.rc2908565912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498027#discussion_r2971866262
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -5,31 +5,31 @@
>    nodejs,
>    fetchNpmDeps,
>    buildPackages,
> -  php84,
> +  php85,

Apparently not, see the comments below
