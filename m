From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Fri, 01 Aug 2025 17:31:47 +0000
Message-ID: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* etcd_3_5: 3.5.21 -> 3.5.22
* etcd_3_5: use underscore for directory name
* etcd_3_5: scope passthru dependencies
* etcd_3_5: darwin network workaround
* etcd_3_5: move buildGoModule pinning to top-level to comply with override interface
* etcd_3_5: add dtomvan as maintainer
* etcd_3_5: remove offline from maintainers for inactivity

Fixes #428249

CC @offline @dtomvan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430176
base-commit: 47230ff98dc2261a505fcd85dad744a13c7f44f0
