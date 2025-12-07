From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apx: add update script
Date: Sun, 07 Dec 2025 18:37:41 +0000
Message-ID: <467851.rc2596508097@nixpkgs.nixlore.dev>
In-Reply-To: <467851.rc2594491168@nixpkgs.nixlore.dev>
References: <467851@nixpkgs.nixlore.dev> <467851.rc2594491168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467851#discussion_r2596508097
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -94,6 +118,7 @@ buildGoModule rec {
>      maintainers = with lib.maintainers; [
>        dit7ya
>        chewblacka
> +      masrlinu

ok, I separated it
