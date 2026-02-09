From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccache: 4.12.2 -> 4.12.3
Date: Mon, 09 Feb 2026 05:55:56 +0000
Message-ID: <488604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488604
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump ccache from 4.12.2 to 4.12.3

## Test plan
- [x] `nix-build -A ccache` succeeds
- [x] `ccache --version` outputs `ccache version 4.12.3`
- [x] `nixfmt` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488604
base-commit: 9db7a797bfc208c0b0a97cb652f14217a89ef09c
