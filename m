From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Fri, 11 Sep 2026 16:29:00 +0000
Message-ID: <555360.rc3991270322@nixpkgs.nixlore.dev>
In-Reply-To: <555360.rc3979642200@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.rc3979642200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r3991270322
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "0-unstable-2026-05-24";
>  
>    src = fetchFromGitHub {
>      owner = "j-evins";
>      repo = "glabels-qt";
> -    tag = "3.99-master602";
> -    hash = "sha256-7MQufoU1GBvmZd8FRn331/PwmwQMuZeuFKQqViRI754=";
> +    tag = "3.99-master638";

hmm, is 3.99 a release number?, I don't know if I should have made it no longer 0.
