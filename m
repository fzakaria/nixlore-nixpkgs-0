From: "sazardev" <sazardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiki: init at 0.8.2
Date: Thu, 30 Jul 2026 15:30:52 +0000
Message-ID: <546353.rc3684029450@nixpkgs.nixlore.dev>
In-Reply-To: <546353.rc3679339995@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev> <546353.rc3679339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353#discussion_r3684029450
X-GitHub-Login: sazardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25256,6 +25256,12 @@
> [...]
>      name = "Arijit Basu";
>    };
> +  sazardev = {
> +    email = "cerberusprogrammer@gmail.com";
> +    github = "sazardev";
> +    githubId = 66286300;
> +    name = "Omar Flores Salazar";
> +  };

Done — split into its own `maintainers: add sazardev` commit, now ordered before the package commit.
