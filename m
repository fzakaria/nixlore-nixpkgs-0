From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.6.3 -> 4.6.4
Date: Wed, 10 Dec 2025 13:21:21 +0000
Message-ID: <469322.rc2606642425@nixpkgs.nixlore.dev>
In-Reply-To: <469322.rc2605914055@nixpkgs.nixlore.dev>
References: <469322@nixpkgs.nixlore.dev> <469322.rc2605914055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469322#discussion_r2606642425
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
> @@ -172,6 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        vandenoever
>        doronbehar
> +      sarunint

Yeah, somehow using Nix makes it easier for me to contributes to a Linux distribution. Weird, right?
