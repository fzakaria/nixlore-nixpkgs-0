From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/modular-services: add portable `process.environment`"
Date: Sat, 25 Jul 2026 07:19:39 +0000
Message-ID: <545519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545519
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#518860

Broke seemingly most downstream module usages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545519
base-commit: 9e3461d3ed9792395b1ebb8e99a9bb7f866cda7b
