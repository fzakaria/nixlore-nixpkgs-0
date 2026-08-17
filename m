From: "pmyjavec" <pmyjavec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terragrunt: 1.1.2 -> 1.1.3
Date: Mon, 17 Aug 2026 03:21:38 +0000
Message-ID: <553512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553512
X-GitHub-Login: pmyjavec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump terragrunt from 1.1.2 to 1.1.3

https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.3

## Test plan
- [x] `nix build .#terragrunt` succeeds
- [x] `terragrunt --version` reports `v1.1.3`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553512
base-commit: c5122232519df97ff79bb28d6836de4fe22edbb7
