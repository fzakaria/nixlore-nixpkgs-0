From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Tue, 20 Jan 2026 19:33:13 +0000
Message-ID: <455502.rc2709796048@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2700600833@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2700600833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2709796048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,112 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  cacert,
> +  yarn-berry,
> +  nodejs,

https://github.com/NixOS/nixpkgs/pull/482047
