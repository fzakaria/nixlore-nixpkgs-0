From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Wed, 17 Dec 2025 19:33:07 +0000
Message-ID: <468244.rc2628385136@nixpkgs.nixlore.dev>
In-Reply-To: <468244.rc2596654966@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.rc2596654966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2628385136
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -42,17 +43,17 @@ let
>  in
>  buildGoModule rec {
>    pname = "forgejo-runner";
> -  version = "11.3.1";
> +  version = "12.1.1";

And now 12.2.0.
