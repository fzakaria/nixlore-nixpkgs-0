From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitypes: 1.1.0 -> 1.1.0.dev3
Date: Wed, 09 Sep 2026 16:21:35 +0000
Message-ID: <561598.rc3970680947@nixpkgs.nixlore.dev>
In-Reply-To: <561598.patch.648179c5ec9d@nixpkgs.nixlore.dev>
References: <561598@nixpkgs.nixlore.dev> <561598.patch.648179c5ec9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561598#discussion_r3970680947
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
> @@ -17,14 +17,14 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "nitypes";
> -  version = "1.1.0";
> +  version = "1.1.0.dev3";

1.1.0.dev3 is older than 1.1.0
