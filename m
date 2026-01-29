From: "MatthiasVervaet" <MatthiasVervaet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-task: 3.45.5 -> 3.48.0
Date: Thu, 29 Jan 2026 11:21:07 +0000
Message-ID: <485020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485020
X-GitHub-Login: MatthiasVervaet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Updates go-task from version 3.45.5 to 3.48.0

## Changes
- Updated version to 3.48.0
- Updated source hash
- Updated vendorHash for Go dependencies

## Test plan
- Built package successfully with `nix-build -A go-task`
- Verified version output: `3.48.0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485020
base-commit: 8f08a0e2d7b25aabe1c10b0dc5e3ecdcbd5f0b73
