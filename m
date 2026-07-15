From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.twitch-chat: 0-unstable-2026-06-13 -> 0-unstable-2026-07-02
Date: Wed, 15 Jul 2026 17:23:28 +0000
Message-ID: <540532.c4983441672@nixpkgs.nixlore.dev>
In-Reply-To: <540532@nixpkgs.nixlore.dev>
References: <540532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540532#issuecomment-4983441672
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trueNAHO wants to merge this PR.
>
> Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:
>
> [...]
> * ❌ trueNAHO is a maintainer of all touched packages on the master branch.
>
> [...]
>
> Maintainers eligible to merge are:
>
> * fpletz
> * SchweGELBin
> * uninsane
>
> ❌ Pull Request could not be merged (#305350)
>
> [...]
>
> https://github.com/NixOS/nixpkgs/blob/18b9261cb3294b6d2a06d03f96872827b8fe2698/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix#L33

This error already occurred in https://github.com/NixOS/nixpkgs/pull/409656#issuecomment-2902106957. Maybe `nixpkgs-merge-bot` handles the special case of `pkgs.mpvScripts.${script}` packages incorrectly.
