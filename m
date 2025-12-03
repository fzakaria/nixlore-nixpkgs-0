From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.11] nixos/chrony: do not require CAP_SYS_TIME when not controlling system clock
Date: Wed, 03 Dec 2025 01:15:01 +0000
Message-ID: <467336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467336
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-25.11`, triggered by a label in #443011.

**Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467336
base-commit: b58e30d3bc7491dd44bb6ba45ef6e7207779a9af
