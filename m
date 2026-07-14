From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Tue, 14 Jul 2026 13:20:15 +0000
Message-ID: <536489.rc3579296903@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3578457387@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3578457387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3579296903
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    {
> +      inherit
> +        pname
> +        version
> +        libName
> +        installTargets
> +        ;
> +

Yeah
