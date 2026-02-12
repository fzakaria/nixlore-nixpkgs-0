From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "applyPatches: fix operator precedence"
Date: Thu, 12 Feb 2026 17:27:04 +0000
Message-ID: <489857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489857
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#489842. Needed to revert https://github.com/NixOS/nixpkgs/pull/488861 which has a bunch more issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489857
base-commit: ae2e2e6fda6c04bce950b82bb321f8e631c46193
