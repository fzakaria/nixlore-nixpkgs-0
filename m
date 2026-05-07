From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nixpkgs.config: make use of the module defined in config.nix"
Date: Thu, 07 May 2026 12:38:46 +0000
Message-ID: <517669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517669
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#489889

Breaks release-checks: https://hydra.nixos.org/build/328382603

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517669
base-commit: 195fce926c57c850f21fc65942d869766b4a8559
