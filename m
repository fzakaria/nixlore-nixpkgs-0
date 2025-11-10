From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Mon, 10 Nov 2025 17:14:57 +0000
Message-ID: <460330.rc2511354339@nixpkgs.nixlore.dev>
In-Reply-To: <460330.rc2511293440@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.rc2511293440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2511354339
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -386,6 +383,7 @@ stdenv.mkDerivation (finalAttrs: {
>        winter
>        sigmasquadron
>        rvdp
> +      lonerOrz

I'm only requesting changes because it should be two commits. Adding yourself as a maintainer is separate from the bump.

More _active_ maintainers are better, yes. Not saying you won't be one, but that's an important distinction. :) Note that there is an aspect of trust here too, as being a maintainer grants you the ability to merge bot bumps.
