From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.142.0 -> 1.143.1
Date: Tue, 27 Oct 2026 18:22:38 +0000
Message-ID: <579744.r5672255463@nixpkgs.nixlore.dev>
In-Reply-To: <579744@nixpkgs.nixlore.dev>
References: <579744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579744#pullrequestreview-5672255463
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.

Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably `release-*` or `master`) instead.
