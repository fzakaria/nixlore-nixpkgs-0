From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komikku: 50.11.0 -> 51.0.0
Date: Wed, 09 Sep 2026 16:24:38 +0000
Message-ID: <553914.rc3970706047@nixpkgs.nixlore.dev>
In-Reply-To: <553914.rc3970151225@nixpkgs.nixlore.dev>
References: <553914@nixpkgs.nixlore.dev> <553914.rc3970151225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553914#discussion_r3970706047
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
> @@ -75,6 +77,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      python-magic
>      rarfile
>      requests
> +    pytesseract

Oops. Fixed and added a second commit to sort the rest alphabetically.
