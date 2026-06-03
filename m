From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.11] tyrolienne: 1.2.0 -> 1.2.2"
Date: Wed, 03 Jun 2026 12:27:42 +0000
Message-ID: <527531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#519132

It broke the build; see discussion on the original PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527531
base-commit: d62c968d66bdc1bfdfdae797d08ba7a2652d8a6e
