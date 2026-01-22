From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ddcutil: 2.2.3 -> 2.2.4"
Date: Thu, 22 Jan 2026 22:57:02 +0000
Message-ID: <482840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482840
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#482501
The update broke on aarch64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482840
base-commit: 2b0c61762bfd659962ec00c5bbe0a81bbbfa2b2a
