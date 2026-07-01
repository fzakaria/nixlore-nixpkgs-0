From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] future-cursors: init
Date: Wed, 01 Jul 2026 15:59:43 +0000
Message-ID: <519926.rc3507386022@nixpkgs.nixlore.dev>
In-Reply-To: <519926@nixpkgs.nixlore.dev>
References: <519926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519926#discussion_r3507386022
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9700,6 +9700,11 @@
>      githubId = 293586;
>      name = "Adam Gamble";
>    };
> +  Gambled23 = {
> +    email = "ipog71@gmail.com";
> +    github = "Gambled23";
> +    githubId = 58153130;
> +    name = "César González Girón";

```suggestion
    name = "César González Girón";
  };
```
Also, you should rebase/squash your commits.
