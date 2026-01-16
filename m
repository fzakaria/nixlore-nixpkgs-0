From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinx: 8.2.3 -> 9.1.0
Date: Fri, 16 Jan 2026 15:36:45 +0000
Message-ID: <480374.rc2698991108@nixpkgs.nixlore.dev>
In-Reply-To: <480374.patch.673a8b2d968f@nixpkgs.nixlore.dev>
References: <480374@nixpkgs.nixlore.dev> <480374.patch.673a8b2d968f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480374#discussion_r2698991108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pytest/default.nix b/pkgs/development/python-modules/sphinx-pytest/default.nix
> @@ -11,14 +11,14 @@
> [...]
> +    owner = "sphinx-extensions2";
>      repo = "sphinx-pytest";
>      tag = "v${version}";
> -    hash = "sha256-oSBBt+hSMs4mvGqibQHoYHXr2j/bpsGOnIMfwfTfWKQ=";
> +    hash = "sha256-z71IrUr3e2oAPeZMjUBwMwy2SkoAA3oxtK4+iR9vLEc=";
>    };
>  
>    nativeBuildInputs = [ flit-core ];

Please also update homepage
