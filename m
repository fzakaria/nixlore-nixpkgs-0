From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.7.1 -> 4.7.5
Date: Fri, 03 Apr 2026 11:26:49 +0000
Message-ID: <505468.rc3032509680@nixpkgs.nixlore.dev>
In-Reply-To: <505468.patch.81ac01742477@nixpkgs.nixlore.dev>
References: <505468@nixpkgs.nixlore.dev> <505468.patch.81ac01742477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505468#discussion_r3032509680
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -68,13 +68,13 @@ let
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "noctalia-shell";
> -  version = "4.7.1";
> +  version = "4.7.4";

4.7.5 released. https://github.com/noctalia-dev/noctalia-shell/releases/tag/v4.7.5
