From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/wrappers: enforce target executable is ELF"
Date: Sat, 03 Oct 2026 14:52:06 +0000
Message-ID: <569862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569862
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#567913

Broke installer tests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569862
base-commit: c23739f11b7d7a73300db0383fcca6bf757837f1
