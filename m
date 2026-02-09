From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-audit: 0.22.0 -> 0.22.1
Date: Mon, 09 Feb 2026 05:55:59 +0000
Message-ID: <488605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488605
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump cargo-audit from 0.22.0 to 0.22.1

## Test plan
- [x] `nix-build -A cargo-audit` succeeds
- [x] `cargo-audit --version` outputs `cargo-audit 0.22.1`
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488605
base-commit: ce031847d1052b833760206f59d6f9e93b24d3a4
