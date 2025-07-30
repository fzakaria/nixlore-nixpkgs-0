From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.05] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 16:03:45 +0000
Message-ID: <429637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429637
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-25.05`, triggered by a label in #429554.

* [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429637
base-commit: b9ee79241b0318c348c64de9ae0f899be03dba46
