From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Mon, 08 Jun 2026 15:35:52 +0000
Message-ID: <528117.rc3374477575@nixpkgs.nixlore.dev>
In-Reply-To: <528117.rc3374359876@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.rc3374359876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3374477575
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  jq,
> +  nodejs_22,

Unused import removed. Thank you for your time!
