From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] haskellPackages.*: drop Gabriella439 as maintainer
Date: Tue, 18 Aug 2026 08:31:42 +0000
Message-ID: <553837.patch.0100807fdca5@nixpkgs.nixlore.dev>
In-Reply-To: <553837@nixpkgs.nixlore.dev>
References: <553837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553837/commits/0100807fdca532abae1e42bcdd3cc1dae4c98cda
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../configuration-hackage2nix/main.yaml       | 42 -------------------
 1 file changed, 42 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index ee3ff1ba10db..4237009ab6f3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -238,48 +238,6 @@ package-maintainers:
     - xmonad-contrib
   erictapen:
     - hakyll
-  Gabriella439:
-    - annah
-    - bench
-    - break
-    - dhall-bash
-    - dhall-docs
-    - dhall-json
-    - dhall-lsp-server
-    - dhall-nix
-    - dhall-nixpkgs
-    - dhall-openapi
-    - dhall-text
-    - dhall-yaml
-    - dhall
-    - dirstream
-    - errors
-    - foldl
-    - index-core
-    - lens-tutorial
-    - list-transformer
-    - managed
-    - mmorph
-    - morte
-    - mvc-updates
-    - mvc
-    - nix-derivation
-    - nix-diff
-    - optional-args
-    - optparse-generic
-    - pipes-bytestring
-    - pipes-concurrency
-    - pipes-csv
-    - pipes-extras
-    - pipes-group
-    - pipes-http
-    - pipes-parse
-    - pipes-safe
-    - pipes
-    - server-generic
-    - total
-    - turtle
-    - typed-spreadsheet
   gridaphobe:
     - located-base
   iblech:
