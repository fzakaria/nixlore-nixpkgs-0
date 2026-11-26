From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-sendmail: enable strictDeps, structuredAttrs
Date: Thu, 26 Nov 2026 10:03:26 +0000
Message-ID: <593528.r6072055189@nixpkgs.nixlore.dev>
In-Reply-To: <593528@nixpkgs.nixlore.dev>
References: <593528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593528#pullrequestreview-6072055189
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
Since this PR also causes 883 rebuilds, it may also be considered a mass rebuild.
Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably either `staging-nixos` or `staging`).
