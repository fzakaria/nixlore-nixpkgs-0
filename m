From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nginx.tests: migrate most to nspawn containers"
Date: Sun, 28 Jun 2026 10:43:46 +0000
Message-ID: <536256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#536169

Feedback from other committer that we absolutely want to tests the hardening here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536256
base-commit: ae02736a91b3ae5dd1b563da2ab0cd1a703d87e2
