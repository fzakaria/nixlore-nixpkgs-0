From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Tue, 03 Feb 2026 21:56:37 +0000
Message-ID: <486323.rc2761170106@nixpkgs.nixlore.dev>
In-Reply-To: <486323.patch.02d3ed4691ad@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev> <486323.patch.02d3ed4691ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#discussion_r2761170106
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Add the maintainer changes in a separate commit. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

> - When adding yourself to `maintainer-list.nix`, make a separate commit with the message `maintainers: add <handle>`.
  Add the commit before those making changes to the package or module.
  See [Nixpkgs Maintainers](./maintainers/README.md) for details.
