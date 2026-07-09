From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 4.2 -> 4.3
Date: Thu, 09 Jul 2026 10:04:43 +0000
Message-ID: <539923.r4661956381@nixpkgs.nixlore.dev>
In-Reply-To: <539923@nixpkgs.nixlore.dev>
References: <539923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539923#pullrequestreview-4661956381
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
Since this PR also causes 557 rebuilds, it may also be considered a mass rebuild.
Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably either `staging-nixos` or `staging`).
