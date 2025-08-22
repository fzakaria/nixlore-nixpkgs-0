From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.12.1 -> 4.14.0
Date: Fri, 22 Aug 2025 16:12:00 +0000
Message-ID: <426123.rc2294141579@nixpkgs.nixlore.dev>
In-Reply-To: <426123.rc2246184423@nixpkgs.nixlore.dev>
References: <426123@nixpkgs.nixlore.dev> <426123.rc2246184423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426123#discussion_r2294141579
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6822,6 +6822,12 @@
> [...]
>      name = "Dominik Ritter";
>    };
> +  droid-hk47 = {
> +    email = "battle.droid.hk47@gmail.com";
> +    github = "Droid-HK47";
> +    githubId = 167867789;
> +    name = "HK47";
> +  };

To avoid doubt: if either of people in this PR discussion want to add yourself as maintainers and review stuff, that's great (I stay in the list to merge the updates, but not currently using it, so I would be in favour); not adding is also fine; but merging a maintainer-list entry without use of the entry in a package needs some explanation of what is going on.
