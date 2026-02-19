From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pnpm_10: 10.28.0 -> 10.30.0"
Date: Thu, 19 Feb 2026 18:41:53 +0000
Message-ID: <492206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492206
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#488068
Closes https://github.com/NixOS/nixpkgs/issues/492121

signal-desktop and splayer were broken by this

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492206
base-commit: a4f6b5cded7849ff365be8cffc464fa6321e6174
