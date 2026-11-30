From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool.sock: Too wide permissions allow unprivileged users to take control
Date: Mon, 30 Nov 2026 16:52:20 +0000
Message-ID: <595662.r6116557653@nixpkgs.nixlore.dev>
In-Reply-To: <595662@nixpkgs.nixlore.dev>
References: <595662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595662#pullrequestreview-6116557653
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-*` or `master`) instead.
