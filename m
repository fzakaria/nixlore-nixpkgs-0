From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 1password-cli: 2.32.0 -> 2.36.0-beta.03
Date: Tue, 07 Jul 2026 07:51:24 +0000
Message-ID: <539185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539185
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- update `1password-cli` to `2.36.0-beta.03`
- refresh linux and darwin source hashes

## Testing
- NIXPKGS_ALLOW_UNFREE=1 nix build .#_1password-cli --no-link --impure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539185
base-commit: 50123dbae72f8013b10f555b6010e01f9f68ef46
