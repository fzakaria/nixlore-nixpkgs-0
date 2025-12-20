From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 20 Dec 2025 08:15:10 +0000
Message-ID: <470084.rc2636928096@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2635865123@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2635865123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2636928096
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +        libical
> +        glib.out
> +        libsoup_3
> +        json-glib
> +        gobject-introspection
> +      ]
> +    else
> +      null;

Done
