From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.05] dua: use finalAttrs pattern, adopt
Date: Wed, 29 Oct 2025 11:23:21 +0000
Message-ID: <456703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial backport of #456578. dua 2.32.2 requires rust 1.88.0, but 25.05 is still on 1.86.0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456703
base-commit: da469ebd170db5b0c9b958cd98ae48f78a39aaf4
