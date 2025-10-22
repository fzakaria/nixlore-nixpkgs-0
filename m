From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 07:23:51 +0000
Message-ID: <450864.rc2450685448@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449156674@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449156674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2450685448
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -569,6 +572,7 @@ with lib.maintainers;
>        maralorn
>        sternenseemann
>        wolfgangwalther
> +      peti

This was meant as "if keeping him in GitHub only creates technical problems". We want these lists to be in sync, so he should now be removed from the GItHub team. The same applies to expipiplus1, btw.

Edit: Read https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3430657889 after writing this comment. I still think this applies.
