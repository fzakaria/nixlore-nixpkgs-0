From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: add faukah to maintainers; modernize
Date: Thu, 27 Aug 2026 13:43:02 +0000
Message-ID: <535843.rc3872273405@nixpkgs.nixlore.dev>
In-Reply-To: <535843.rc3869451172@nixpkgs.nixlore.dev>
References: <535843@nixpkgs.nixlore.dev> <535843.rc3869451172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535843#discussion_r3872273405
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
> @@ -101,6 +104,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        bpmct
>        developmentcats
> +      faukah

> can you add yourself at the bottom of the list instead please? everyone else there works at https://github.com/coder :)

What does that have to do with anything? Fwiw it'd make more sense to keep the list alphabetically sorted as it is right now.
