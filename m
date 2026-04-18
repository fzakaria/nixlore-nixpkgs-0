From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/amazon-image: default to raw format instead of vpc"
Date: Sat, 18 Apr 2026 15:45:07 +0000
Message-ID: <511177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511177
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#510086

We need to revert this due to hydra size limits :(

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511177
base-commit: 232434a1124d7c2c061bb3381f833cd85329caf9
