From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell.packages.ghc914.ghc-exactprint: override source in place
Date: Sun, 06 Dec 2026 11:36:31 +0000
Message-ID: <598288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598288
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the generated Hackage package set and set the ghc-exactprint 1.14.4.0 version and source hash in the GHC 9.14 override.

For @sternenseemann.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598288
base-commit: 47728d5e83aa226a02cbccfe908c28d801a99b23
