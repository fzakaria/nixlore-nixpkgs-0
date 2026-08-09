From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 16:53:48 +0000
Message-ID: <550592.rc3744534718@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3742742060@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3742742060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3744534718
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/darwin-bundle-hook.sh b/pkgs/kde/lib/darwin-bundle-hook.sh
> @@ -0,0 +1,42 @@
> +# shellcheck shell=bash
> +# shellcheck disable=SC2154
> +
> +fixDarwinBundles() {

it looks quite sound to me
