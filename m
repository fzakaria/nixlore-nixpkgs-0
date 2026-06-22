From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux_6_12: 6.12.93 -> 6.12.94"
Date: Mon, 22 Jun 2026 10:25:34 +0000
Message-ID: <534203.r4543176359@nixpkgs.nixlore.dev>
In-Reply-To: <534203@nixpkgs.nixlore.dev>
References: <534203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534203#pullrequestreview-4543176359
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-25.11`, but this PR rebuilds all NixOS tests.

Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging-nixos-25.11`).
