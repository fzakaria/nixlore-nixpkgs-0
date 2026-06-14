From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbang: migrate to pyproject; use tag and hash
Date: Sun, 14 Jun 2026 12:54:28 +0000
Message-ID: <530369.rc3409563326@nixpkgs.nixlore.dev>
In-Reply-To: <530369.rc3390051311@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev> <530369.rc3390051311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369#discussion_r3409563326
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
> @@ -24,4 +26,4 @@ python3Packages.buildPythonApplication rec {
>      maintainers = [ lib.maintainers.madjar ];
>      platforms = lib.platforms.all;

@madjar which BSD variant are you referring to on your project? Can you also add a LICENSE file for clarity? thx
