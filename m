From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 18:39:27 +0000
Message-ID: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_6: init 3.6.4

Release: https://github.com/etcd-io/etcd/releases/tag/v3.6.4

Changelog: https://github.com/etcd-io/etcd/blob/main/CHANGELOG/CHANGELOG-3.6.md

Migration notes: https://etcd.io/docs/v3.6/upgrades/upgrade_3_6/

Known future/pending work:
- Etcd 3.6 tests needs work and is pending. (I don't have a solution for it yet.)
  - Updating latest etcd version should happen after etcd_3_6 is fully tested.

CC @dtomvan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430436
base-commit: 183cc3f89de0256192e7cabe7f3f5559714ae261
