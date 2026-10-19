From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: 8.4 -> 8.5
Date: Mon, 19 Oct 2026 07:12:18 +0000
Message-ID: <575759.rc4311173964@nixpkgs.nixlore.dev>
In-Reply-To: <575759.rc4310202352@nixpkgs.nixlore.dev>
References: <575759@nixpkgs.nixlore.dev> <575759.rc4310202352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575759#discussion_r4311173964
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4394,7 +4391,7 @@ with pkgs;
>    # PHP interpreters, packages and extensions.
>    #
>    # Set default PHP interpreter, extensions and packages
> -  php = php84;
> +  php = php85;

It already is though: https://github.com/NixOS/nixpkgs/pull/575759/changes/47ae95de36bc2d960f33c5ea39ab2aa355d68089
