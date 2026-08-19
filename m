From: "ShevRuslan1" <ShevRuslan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] refract: init at 1.3.4
Date: Wed, 19 Aug 2026 20:03:46 +0000
Message-ID: <554448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554448
X-GitHub-Login: ShevRuslan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Refract, an open-source Minecraft launcher built with Tauri.

Tested with:
- nix-build -A refract
- Rust checks/tests
- Tauri install and fixup hooks

The package builds successfully on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554448
base-commit: e9afdfcef34d8c159ef13af757aa65500761b604
