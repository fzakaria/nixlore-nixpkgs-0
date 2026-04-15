From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgs/by-name/gr/gridix: init at 5.0.0
Date: Wed, 15 Apr 2026 02:09:49 +0000
Message-ID: <510152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510152
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add Gridix as a new package under pkgs/by-name/gr
- package release v5.0.0 from upstream GitHub tag
- add `mcbsmartboy` to maintainers

## Testing
- nix-instantiate . -A gridix
- nix-build . -A gridix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510152
base-commit: 37d5693a2c190088dc875db687fb550da79c742d
