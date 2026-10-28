From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgfmt: init at 2.3.1
Date: Wed, 28 Oct 2026 09:36:05 +0000
Message-ID: <572165.rc4398973002@nixpkgs.nixlore.dev>
In-Reply-To: <572165.patch.bd477bcaa5a0@nixpkgs.nixlore.dev>
References: <572165@nixpkgs.nixlore.dev> <572165.patch.bd477bcaa5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572165#discussion_r4398973002
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1691,6 +1691,11 @@
>      githubId = 26391003;
>      name = "Amadej Kastelic";
>    };
> +  amaidurova = {
> +    name = "An Mai";
> +    github = "amaidurova";
> +    githubId = 295547583;

Most other entries here are ordered alphabetically.

```suggestion
    github = "amaidurova";
    githubId = 295547583;
    name = "An Mai";
```
