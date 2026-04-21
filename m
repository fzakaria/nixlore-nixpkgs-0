From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter"
Date: Tue, 21 Apr 2026 09:19:52 +0000
Message-ID: <512033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512033
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users have reported breakages, see comments in the original PR: NixOS/nixpkgs#510391

Reverts NixOS/nixpkgs#510391

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512033
base-commit: 1d1bf85589666ca868dfbc356c6b8771ca5252bd
