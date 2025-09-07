From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:55:19 +0000
Message-ID: <440794.rc2328602749@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328602749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -26,7 +26,7 @@
>  
>  - GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was probably broken anyway.
>  
> -- GHC 8.10 and 9.0.2, and their package sets, have been removed.
> +- GHC 8.10, 9.2, and 9.0.2, and their package sets, have been removed.

Let's put these in order.
