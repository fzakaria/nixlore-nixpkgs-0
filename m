From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci:_npins_=E2=86=92_flake?=
Date: Mon, 12 Oct 2026 00:59:10 +0000
Message-ID: <531232.c6115876752@nixpkgs.nixlore.dev>
In-Reply-To: <531232@nixpkgs.nixlore.dev>
References: <531232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531232#issuecomment-6115876752
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 do you think something like this is worth it, to be able to bump CI pins using dependabot and manage inputs using native nix-command tooling? Or do you think we're better off sticking with npins and adding a scheduled workflow if/when we want automatic update PRs?

I'm happy to close this or revive it either way.
