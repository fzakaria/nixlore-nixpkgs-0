From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] haskellPackages.*: drop poscat as maintainer
Date: Tue, 18 Aug 2026 08:31:44 +0000
Message-ID: <553837.patch.b04bb80014b1@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/b04bb80014b1804f1fd676e951f37b79810f06b4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 452a9511ba83..2415e04bb43b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -353,8 +353,6 @@ package-maintainers:
     - xmonad-contrib
   phijor:
     - cornelis
-  poscat:
-    - hinit
   psibi:
     - path-pieces
     - persistent
