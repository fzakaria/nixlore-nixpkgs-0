From: "Circuit-Overtime" <Circuit-Overtime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plum: init at 2.2.0
Date: Tue, 24 Nov 2026 08:51:16 +0000
Message-ID: <592489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592489
X-GitHub-Login: Circuit-Overtime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**First commit:** Adds a new package, `plum`, version `2.2.0`, under `pkgs/by-name/pl/plum/`.

**About:** Plum is the compiler, virtual machine, and toolchain for the Plumlang programming language, distributed as a single binary.

**Homepage:** https://plum.elixpo.com/  
**Source:** https://github.com/plumlang/plumlang  
**License:** Apache-2.0

The package is built from source using `make` and has no dependencies other than a C compiler.

**Second commit:** Adds `Circuit-Overtime` to `maintainers/maintainer-list.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592489
base-commit: 1c86e16bde77dbba351a539f4e71694db98f4ad8
