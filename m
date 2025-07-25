From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-toggle-popup: init at 0.4.2
Date: Fri, 25 Jul 2025 12:30:38 +0000
Message-ID: <428294.rc2230966262@nixpkgs.nixlore.dev>
In-Reply-To: <428294.patch.d3e3d9c9bf2b@nixpkgs.nixlore.dev>
References: <428294@nixpkgs.nixlore.dev> <428294.patch.d3e3d9c9bf2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428294#discussion_r2230966262
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -24508,6 +24508,12 @@
> [...]
>      name = "Edwin Mackenzie-Owen";
>    };
> +  szaffarano = {
> +    email = "sebas@zaffarano.com.ar";
> +    github = "szaffarano";
> +    githubId = 58266;
> +    name = "Sebastián Zaffarano";
> +  };

New maintainer entry should be added in a separate commit (within this PR, don't open a new one) that **precedes** new content
