From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] haskellPackages.*: drop Anton-Latukha as maintainer
Date: Sun, 17 May 2026 14:03:25 +0000
Message-ID: <521260.patch.8f7c86887d5e@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/8f7c86887d5e81f072c3caf45e0a2efb41ed4b01
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index f991371c939c..20325dcdbb60 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -172,10 +172,6 @@ package-maintainers:
     - universe
     - universe-some
     - warp
-  Anton-Latukha:
-    - hnix
-    - hnix-store-core
-    - hnix-store-remote
   artem:
     - BNFC-meta
     - alex-meta
