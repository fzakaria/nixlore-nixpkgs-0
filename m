From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 10 Aug 2026 15:38:05 +0000
Message-ID: <526691.rc3750997591@nixpkgs.nixlore.dev>
In-Reply-To: <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r3750997591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -21,30 +21,47 @@
> [...]
>      owner = "flashinfer-ai";
>      repo = "flashinfer";
>      tag = "v${finalAttrs.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
> +    hash = "sha256-mhmjIX1Whats3JUjrMr27mY7o3DR4D/Wg5XCJrFHqEY=";
>    };
> +  # src = /home/gaetan/nix/nixpkgs-packages/flashinfer;

```suggestion
```
