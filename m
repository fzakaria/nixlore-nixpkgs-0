From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komikku: 50.11.0 -> 51.0.0
Date: Thu, 10 Sep 2026 19:24:10 +0000
Message-ID: <553914.rc3982702372@nixpkgs.nixlore.dev>
In-Reply-To: <553914.rc3970151225@nixpkgs.nixlore.dev>
References: <553914@nixpkgs.nixlore.dev> <553914.rc3970151225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553914#discussion_r3982702372
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
> @@ -75,6 +77,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      python-magic
>      rarfile
>      requests
> +    pytesseract

Thanks. FYI version [50.15.0](https://codeberg.org/valos/Komikku/releases/tag/v50.15.0) is out by now.
