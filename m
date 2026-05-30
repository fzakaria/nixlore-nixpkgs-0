From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] repoconductor, himitsu-bako: init
Date: Sat, 30 May 2026 09:04:27 +0000
Message-ID: <525584.rc3328491450@nixpkgs.nixlore.dev>
In-Reply-To: <525584.patch.291dbc223704@nixpkgs.nixlore.dev>
References: <525584@nixpkgs.nixlore.dev> <525584.patch.291dbc223704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525584#discussion_r3328491450
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25283,6 +25143,12 @@
> [...]
>      githubId = 5584672;
>    };
> +  shichirouji21 = {
> +    name = "shichirouji21";
> +    email = "shichirouji21@proton.me";
> +    github = "shichirouji21";
> +    githubId = 189993052;
> +  };

should be in a separate commit with message: "maintainers: add shichirouji21"
