From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcey: init at 3.6.5
Date: Mon, 20 Apr 2026 15:41:25 +0000
Message-ID: <504862.rc3111873654@nixpkgs.nixlore.dev>
In-Reply-To: <504862.patch.e1a817a38c08@nixpkgs.nixlore.dev>
References: <504862@nixpkgs.nixlore.dev> <504862.patch.e1a817a38c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504862#discussion_r3111873654
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19401,6 +19401,11 @@
>      github = "nilathedragon";
>      githubId = 43315617;
>    };
> +  nilstate = {
> +    github = "nilstate";
> +    githubId = 269846557;
> +    name = "0state OSS";
> +  };

Nixpkgs maintainers must be individuals, not organizations. See https://github.com/NixOS/org/issues/220#issuecomment-3678147410
