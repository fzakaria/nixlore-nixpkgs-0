From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Revert "staging-nixos merge for 2026-06-19"
Date: Wed, 24 Jun 2026 09:05:35 +0000
Message-ID: <534864.r4560711982@nixpkgs.nixlore.dev>
In-Reply-To: <534864@nixpkgs.nixlore.dev>
References: <534864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534864#pullrequestreview-4560711982
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
Since this PR also causes 845 rebuilds, it may also be considered a mass rebuild.
Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably either `staging-nixos` or `staging`).
