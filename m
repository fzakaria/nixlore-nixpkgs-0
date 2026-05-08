From: "allen-liaoo" <allen-liaoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywalfox-native: fix src for version 2.9.0
Date: Fri, 08 May 2026 00:50:04 +0000
Message-ID: <517868.rc3205541579@nixpkgs.nixlore.dev>
In-Reply-To: <517868.rc3205495670@nixpkgs.nixlore.dev>
References: <517868@nixpkgs.nixlore.dev> <517868.rc3205495670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517868#discussion_r3205541579
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
> @@ -11,8 +11,8 @@ python3.pkgs.buildPythonApplication {
>    src = fetchFromGitHub {
>      owner = "Frewacom";
>      repo = "pywalfox-native";
> -    rev = "7ecbbb193e6a7dab424bf3128adfa7e2d0fa6ff9";
> -    hash = "sha256-i1DgdYmNVvG+mZiFiBmVHsQnFvfDFOFTGf0GEy81lpE=";
> +    rev = "2622afac5995c96cc4db71c1ff9311308642cdbb";

Done 👍
