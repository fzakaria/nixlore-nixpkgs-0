From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.home-assistant-chip-wheels: 2025.4.0 -> 2025.7.0
Date: Sat, 11 Oct 2025 14:23:56 +0000
Message-ID: <450740.rc2422902792@nixpkgs.nixlore.dev>
In-Reply-To: <450740.patch.6079ac3b0f42@nixpkgs.nixlore.dev>
References: <450740@nixpkgs.nixlore.dev> <450740.patch.6079ac3b0f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450740#discussion_r2422902792
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-path/default.nix b/pkgs/development/python-modules/python-path/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  setuptools,
> +  wheel,

unused
