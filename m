From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-25.05] {libtorrent,rtorrent}: 0.15.1 -> 0.15.5
Date: Sat, 30 Aug 2025 19:11:01 +0000
Message-ID: <438704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438704
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #406051, #421264, #423030, #423209 to `release-25.05`.

Cherry-pick check will fail due to f432d7fea7ecf184c1b0d2152deacf860e1f67c2.

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438704
base-commit: ef80e28a7786ff6229fc9bb9ea43820543937a95
