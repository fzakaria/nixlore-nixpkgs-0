From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gridix: init at 2.0.1
Date: Tue, 30 Dec 2025 15:37:39 +0000
Message-ID: <475343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475343
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add gridix, a fast, secure, cross-platform database management tool with Helix/Vim keybindings.

### Features
- Support for SQLite, MySQL, and PostgreSQL
- Helix/Vim-style keyboard navigation
- SSH tunnel support for remote databases
- Data import/export (CSV, JSON)
- SQL syntax highlighting

### Metadata
- Homepage: https://github.com/MCB-SMART-BOY/Gridix
- License: Apache-2.0

### Things done

- [x] Built on x86_64-linux
- [x] Tested locally with `nix-build -A gridix`
- [x] All 79 tests pass

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475343
base-commit: 6d6a82e3a039850b67793008937db58924679837
