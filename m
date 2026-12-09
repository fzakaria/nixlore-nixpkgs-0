From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mixing-station: fix download url change
Date: Wed, 09 Dec 2026 10:48:17 +0000
Message-ID: <599781.r6258702298@nixpkgs.nixlore.dev>
In-Reply-To: <599781@nixpkgs.nixlore.dev>
References: <599781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599781#pullrequestreview-6258702298
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-*` or `master`) instead.
