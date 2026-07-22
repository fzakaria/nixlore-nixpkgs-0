From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 22 Jul 2026 07:14:33 +0000
Message-ID: <534657.rc3628228729@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3610941862@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3610941862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3628228729
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md

A lot of people who can merge this PR have already informed you that adding `CLAUDE.md` to the same PR is a bad idea. If you need additional confirmation, then here's me, someone who can technically merge this, informing you that your changes are more likely to be accepted if they're separated into independent PRs. If there is a consensus that `AGENTS.md` is a good idea (looking at the thread, I do not believe this is the case yet), then the PR adding `AGENTS.md` will be merged, regardless of what the consensus is on the unrelated `CLAUDE.md` symlink.
