From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Maintainers: Add myself as a potential maintainer.
Date: Sat, 22 Nov 2025 10:04:27 +0000
Message-ID: <463919.r3496443165@nixpkgs.nixlore.dev>
In-Reply-To: <463919@nixpkgs.nixlore.dev>
References: <463919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463919#pullrequestreview-3496443165
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs. Generally, maintainers are added to packages before having their information added to the maintainer list. I've noticed you contributed to `bzip2` and `ipfs`. You probably want to add your maintainer entry in those packages' `meta.maintainers` attribute.

Please also consult our [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and reword your commits appropriately.
