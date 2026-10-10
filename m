From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Sat, 10 Oct 2026 23:34:39 +0000
Message-ID: <571142.c6103362677@nixpkgs.nixlore.dev>
In-Reply-To: <571142@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6103362677
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR's base branch is set to `staging-nixos`, but this PR causes 1705 rebuilds. It is therefore considered a mass rebuild. Please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging`).

I'll add an exemption for this. https://github.com/NixOS/nixpkgs/pull/572634
