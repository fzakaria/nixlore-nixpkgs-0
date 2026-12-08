From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nc patch 26.11
Date: Tue, 08 Dec 2026 12:26:22 +0000
Message-ID: <599219.r6240430377@nixpkgs.nixlore.dev>
In-Reply-To: <599219@nixpkgs.nixlore.dev>
References: <599219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599219#pullrequestreview-6240430377
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-26.11` or `master`) instead.
