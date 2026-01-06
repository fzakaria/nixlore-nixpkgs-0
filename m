From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 06 Jan 2026 20:55:55 +0000
Message-ID: <475183.r3632430898@nixpkgs.nixlore.dev>
In-Reply-To: <475183@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#pullrequestreview-3632430898
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a clear structural improvement.

I'm very confident in the nix changes, especially due to zero rebuilds. I'm less confident reviewing the update scripts, but @theCapypara is probably one of the most familiar with the jetbrains update scripts, so I trust his judgement.

I'd ideally like to have ACK from some jetbrains maintainers, but if no one has any immediate feedback I plan to merge _soon_ to unblock any planned followup work.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
