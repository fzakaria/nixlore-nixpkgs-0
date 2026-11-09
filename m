From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] variety: 0.9.0-b1 -> 0.9.2
Date: Mon, 09 Nov 2026 18:15:29 +0000
Message-ID: <585616.rc4516276652@nixpkgs.nixlore.dev>
In-Reply-To: <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
References: <585616@nixpkgs.nixlore.dev> <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585616#discussion_r4516276652
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
> @@ -58,14 +56,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>        httplib2
>        lxml
> +      packaging
>        pillow
>        pycairo
>        pygobject3
>        requests
> -      setuptools

https://github.com/varietywalls/variety/commit/e47e6bdfe4db957fc2132ee7a7ef4235dfbc3f4d
