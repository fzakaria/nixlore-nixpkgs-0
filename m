From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Wed, 30 Jul 2025 16:14:14 +0000
Message-ID: <428701.rc2243202585@nixpkgs.nixlore.dev>
In-Reply-To: <428701.rc2242858937@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.rc2242858937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2243202585
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +        gnused
> +        gnugrep
> +        ncurses # tput
> +        unixtools.column
> +        unixtools.locale
> +        unixtools.more
> +        coreutils
> +      ]}

ok tests pass with resholve version
