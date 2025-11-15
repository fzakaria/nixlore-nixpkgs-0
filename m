From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] urbit: 3.5 -> 4.2
Date: Sat, 15 Nov 2025 19:57:12 +0000
Message-ID: <462029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462029
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also simplify both the derivation and the updater script for robustness (nix-prefetch was having weird errors, but we can do without nix-prefetch)

https://github.com/urbit/vere/releases/tag/vere-v4.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462029
base-commit: b7d8186a6dc7c9cf2b74a9d391df426d7c1ddbf6
