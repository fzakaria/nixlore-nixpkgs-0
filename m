From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 15:09:10 +0000
Message-ID: <514876.rc3202504636@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.baa1fd0958af@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.baa1fd0958af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202504636
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5514,6 +5496,12 @@
> [...]
>      name = "B YI";
>    };
> +  coolcuber = {
> +    email = "rpgeorg@clemson.edu";
> +    github = "coolcuber";
> +    githubId = 35880825;
> +    name = "Ross George";
> +  };

Please rebase so the commit adding `coolcuber` to `maintainer-list.nix` is the first of the PR.
