From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/8]_[Backport_release-25.05]_h2o:_2.3.0.20250430_?= =?utf-8?q?=E2=86=92_2.3.0-rolling-2025-08-22?=
Date: Sat, 30 Aug 2025 21:40:46 +0000
Message-ID: <438724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #408614 #424618 #433400 #435772 to `release-25.05`.

These should all be stable, non-breaking changes: see https://discourse.nixos.org/t/unstable-stable-versioning-semantics-for-trunk-based-maintainence-mode-packages/68103.

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438724
base-commit: ef80e28a7786ff6229fc9bb9ea43820543937a95
