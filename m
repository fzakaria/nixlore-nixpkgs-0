From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Sat, 11 Apr 2026 01:02:10 +0000
Message-ID: <498876.rc3067280274@nixpkgs.nixlore.dev>
In-Reply-To: <498876.patch.eb8c520d4685@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev> <498876.patch.eb8c520d4685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#discussion_r3067280274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -2,25 +2,36 @@
> [...]
>    versionCheckHook,
>    writableTmpDirAsHomeHook,
>  }:
>  
>  buildGoModule (finalAttrs: {
>    pname = "beads";
> -  version = "0.42.0";
> +  version = "0.61.0";

There are 5 new versions that have the patch integrated.
