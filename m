From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.12 -> 15.0.0, forgejo: 14.0.4 -> 15.0.0
Date: Thu, 16 Apr 2026 17:28:10 +0000
Message-ID: <510639.rc3095131168@nixpkgs.nixlore.dev>
In-Reply-To: <510639.patch.0fc5f863980e@nixpkgs.nixlore.dev>
References: <510639@nixpkgs.nixlore.dev> <510639.patch.0fc5f863980e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510639#discussion_r3095131168
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -122,7 +122,7 @@
>  
>  - `elegant-sddm` has been updated to be Qt6 compatible. Themes for SDDM are slightly different so read the [wiki](https://wiki.nixos.org/wiki/SDDM_Themes) for more.
>  
> -- `forgejo` has been updated to major version 14. For more information, see the [release blog post](https://forgejo.org/2026-01-release-v14-0/) and [full release notes](https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/14.0.0.md)
> +- `forgejo-lts` has been updated to major version 15. For more information, see the [release blog post](https://forgejo.org/2026-04-release-v15-0/) and [full release notes](https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/15.0.0.md)

I targeted this to forgejo-lts. Non-lts is constantly being updated, so I don't see the value in having twice yearly release notes for it.
