From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] gitlab: 19.4.3 -> 19.5.3
Date: Thu, 29 Oct 2026 16:18:00 +0000
Message-ID: <580574.r5701130332@nixpkgs.nixlore.dev>
In-Reply-To: <580574@nixpkgs.nixlore.dev>
References: <580574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580574#pullrequestreview-5701130332
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-26.05` or `master`) instead.
