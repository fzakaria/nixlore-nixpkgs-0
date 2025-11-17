From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pure-lua -> vimPlugins.moonlight
Date: Mon, 17 Nov 2025 00:19:41 +0000
Message-ID: <462405.rc2532349812@nixpkgs.nixlore.dev>
In-Reply-To: <462405@nixpkgs.nixlore.dev>
References: <462405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462405#discussion_r2532349812
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5114,6 +5114,12 @@
>      githubId = 327028;
>      name = "Cole Mickens";
>    };
> +  colepearson = {
> +    name = "Cole Pearson";
> +    github = "Robotboy26";
> +    githubId = 113060096;

If you are not using this anywhere in this PR, it should be a separate PR
