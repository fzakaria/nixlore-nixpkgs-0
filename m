From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 17:14:35 +0000
Message-ID: <441723.c3275809467@nixpkgs.nixlore.dev>
In-Reply-To: <441723@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723#issuecomment-3275809467
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently out so I'll test the commits worked when I'm home

No rush. Thanks for working on this and acting on feedback in a collaborative way!

Ignore me if you already know this, but just a heads up for once you're home and have things tested: we'd also expect the commit history to be cleaned up so that each "change" is represented by a single commit.

Here, as this PR _arguably_ only does one thing (update the package), that'd mean squashing all commits into a single commit.

You can read more about this in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
