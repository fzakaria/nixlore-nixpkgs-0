From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfizz-ui: new package, to reflect the upstream split of sfizz
Date: Sun, 14 Dec 2025 12:36:18 +0000
Message-ID: <457744.rc2617027057@nixpkgs.nixlore.dev>
In-Reply-To: <457744.rc2616221574@nixpkgs.nixlore.dev>
References: <457744@nixpkgs.nixlore.dev> <457744.rc2616221574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457744#discussion_r2617027057
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilimage
> +    libxkbcommon
> +    cairo
> +    glib
> +    freetype
> +    pango
> +    zenity

Done
