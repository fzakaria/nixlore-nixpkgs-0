From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] haskellPackages.*: drop ivanbrennan as maintainer
Date: Sun, 17 May 2026 14:03:27 +0000
Message-ID: <521260.patch.a9d59c8d1852@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/a9d59c8d1852b697fa2fb64a7359653766672c12
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 3286e9bcaee7..b0d954e546a3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -225,9 +225,6 @@ package-maintainers:
     - located-base
   iblech:
     - Agda
-  ivanbrennan:
-    - xmonad
-    - xmonad-contrib
   jb55:
     # - bson-lens
     - cased
