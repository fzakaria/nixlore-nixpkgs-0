From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname-debian: enable strictDeps, enable structuredAttrs
Date: Wed, 09 Dec 2026 23:18:44 +0000
Message-ID: <600084.r6271021561@nixpkgs.nixlore.dev>
In-Reply-To: <600084@nixpkgs.nixlore.dev>
References: <600084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600084#pullrequestreview-6271021561
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209231844.tURFWZTCmhwpJtfOGMpzpzJ5Jue-i-HDRK7ceowo07c@z>

The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
Since this PR also causes 768 rebuilds, it may also be considered a mass rebuild.
Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably either `staging-nixos` or `staging`).
