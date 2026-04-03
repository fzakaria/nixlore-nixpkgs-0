From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: fix `nix repl` command usage in NixOS manual
Date: Fri, 03 Apr 2026 10:04:26 +0000
Message-ID: <506255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506255
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are various other places where this is wrong in the manual.

`nix repl` now needs the `-f` flag when used with `'<nixpkgs/nixos>'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506255
base-commit: 5daa6fcb28dd9e4a394bf609eccf138857cc0f8c
