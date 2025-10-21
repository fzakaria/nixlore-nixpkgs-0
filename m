From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 23:19:12 +0000
Message-ID: <450864.rc2449949742@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449156674@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449156674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449949742
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -569,6 +572,7 @@ with lib.maintainers;
>        maralorn
>        sternenseemann
>        wolfgangwalther
> +      peti

@maralorn To be clear, there's no technical issues with keeping him. It just means that he'll also get requested for PRs that change packages with `lib.team.haskell` as a maintainer
