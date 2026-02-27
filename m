From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "passt: 2025_09_19.623dbf6 -> 2026_01_20.386b5f5"
Date: Fri, 27 Feb 2026 13:03:35 +0000
Message-ID: <494814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#492083

Let's revert until this regression is investigated:
https://hydra.nixos.org/build/322995147/nixlog/96/tail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494814
base-commit: 4a9c28f19e6eef3e2dd17bc2732616b5d1ea6bbb
