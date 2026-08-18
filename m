From: "Juwan-Hwang" <Juwan-Hwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zephyr: init at 2.4.3
Date: Tue, 18 Aug 2026 19:48:50 +0000
Message-ID: <554038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554038
X-GitHub-Login: Juwan-Hwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add Zephyr, a modern, lightweight Mihomo GUI client built with Rust and Tauri v2.

###### Things done
- [x] Tested whether package builds on my platform (x86_64-linux)
- [x] Fits `pkgs/by-name` architecture
- [x] Tested desktop file and executable integration
- [x] Passes nixpkgs package conventions and license verification (MIT)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554038
base-commit: cacac5ac351a010599d9f9d106acfed25a8e4c77
