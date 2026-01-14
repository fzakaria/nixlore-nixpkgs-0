From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-code: 2.1.6 -> 2.1.7
Date: Wed, 14 Jan 2026 06:58:21 +0000
Message-ID: <479949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479949
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update claude-code from 2.1.6 to 2.1.7
- Update vscode-extensions.anthropic.claude-code from 2.1.6 to 2.1.7

## Changelog
https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md

## Build verification
Both packages build successfully:
- `nix-build -A claude-code`
- `nix-build -A vscode-extensions.anthropic.claude-code`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479949
base-commit: 23cbe0fdc9f24a2736f49af5fdb19c2c75df8b73
