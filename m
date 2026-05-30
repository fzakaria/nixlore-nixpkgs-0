From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_lib/systems_cleanup,_drop_legacy_U=E2=80=90Boot?= =?utf-8?q?_image_format,_drop_uImage_support?=
Date: Sat, 30 May 2026 07:11:32 +0000
Message-ID: <525860.r4394885778@nixpkgs.nixlore.dev>
In-Reply-To: <525860@nixpkgs.nixlore.dev>
References: <525860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525860#pullrequestreview-4394885778
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but this PR rebuilds all NixOS tests.
Since this PR also causes 783 rebuilds, it may also be considered a mass rebuild.
Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably either `staging-nixos` or `staging`).
