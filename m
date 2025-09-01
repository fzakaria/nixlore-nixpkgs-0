From: "tphanir" <tphanir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 07:00:25 +0000
Message-ID: <439091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439091
X-GitHub-Login: tphanir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Pairing-Based Cryptography (PBC) library by Stanford. It's a C library for pairing-based cryptosystems widely used in cryptography research and applications.

Also adds myself to the maintainers list.

---

Things done

Built on platform:
[x] x86_64-linux
[ ] aarch64-linux
[ ] x86_64-darwin
[ ] aarch64-darwin


Tested, as applicable:
[x] Built with nix-build
[x] Linked successfully with a sample C program including the library
[ ] Ran nixpkgs-review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439091
base-commit: 36b672f59e7e1bffe4c8218264405934023cc7f8
