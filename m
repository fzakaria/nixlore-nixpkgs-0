From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] haskellPackages.*: drop Anton-Latukha as maintainer
Date: Tue, 18 Aug 2026 08:31:47 +0000
Message-ID: <553837.patch.8f7c86887d5e@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/8f7c86887d5e81f072c3caf45e0a2efb41ed4b01
X-GitHub-Login: wolfgangwalther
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
