From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] haskellPackages.*: drop arturcygan as maintainer
Date: Tue, 18 Aug 2026 08:31:41 +0000
Message-ID: <553837.patch.89e7632843b1@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/89e7632843b1ccf88f8b4bbe134c080f82398bc7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 24cb73c665d3..ee3ff1ba10db 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -187,8 +187,6 @@ package-maintainers:
     - smtlib-backends-process
     - smtlib-backends-tests
     - vector-hashtables
-  arturcygan:
-    - hevm
   athas:
     - futhark
   auscyber:
