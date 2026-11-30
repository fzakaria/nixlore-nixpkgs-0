From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] orbiscreen: init at 0.46.0
Date: Mon, 30 Nov 2026 02:26:59 +0000
Message-ID: <595330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595330
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Orbiscreen, a Linux host that turns Android tablets and phones into secondary displays over Wi-Fi or USB.

- Source: https://github.com/shadow-x78/orbiscreen
- Builds the Rust workspace and the Qt 6 GUI with cargoLock
- Source hash for v0.46.0 was computed with nix-prefetch-url --unpack
- Adds the maintainer entry for shadow-x78

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595330
base-commit: 5ee2c05e40938a82289ed66e3680b6b69d9a178e
