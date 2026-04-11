From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Sat, 11 Apr 2026 07:42:24 +0000
Message-ID: <498876.rc3067753112@nixpkgs.nixlore.dev>
In-Reply-To: <498876.rc3067280274@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev> <498876.rc3067280274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#discussion_r3067753112
X-GitHub-Login: imcvampire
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

Thank you for reviewing. I have updated it to the latest version: 1.0.0
