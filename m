From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows11-fonts: init at 10.0.26300.9457
Date: Sun, 15 Nov 2026 17:06:40 +0000
Message-ID: <588621.rc4579338567@nixpkgs.nixlore.dev>
In-Reply-To: <588621.rc4578993084@nixpkgs.nixlore.dev>
References: <588621@nixpkgs.nixlore.dev> <588621.rc4578993084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588621#discussion_r4579338567
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27918,6 +27918,13 @@
> [...]
>    };
> +  sobte = {
> +    matrix = "@sobte:matrix.org";
> +    email = "nixos@sobte.me";
> +    github = "Sobte";
> +    githubId = 22280111;
> +    name = "Sobte";
> +  };

Removed, I'm the only maintainer now. Sobte stays as co-author of the commit.
