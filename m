From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-fsharp: 0.3.12-unstable-2026-09-12 -> 0.3.13-unstable-2026-11-27
Date: Mon, 23 Nov 2026 22:46:05 +0000
Message-ID: <592310.patch.a06c4cc9cdf8@nixpkgs.nixlore.dev>
In-Reply-To: <592310@nixpkgs.nixlore.dev>
References: <592310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592310/commits/a06c4cc9cdf86dca239f3ae76865db21997163a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 190bc35aa113..5e2d26e613b2 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -840,10 +840,10 @@
   };
 
   fsharp = {
-    version = "0.3.12-unstable-2026-09-12";
+    version = "0.3.13-unstable-2026-11-27";
     url = "github:ionide/tree-sitter-fsharp";
-    rev = "aefd0c8741bdf3aeb827a228aa4a996a6536697e";
-    hash = "sha256-mFZaHFq1hdJfCKfxgmiHwX1BXYl0r46ncZ6dDPo2aII=";
+    rev = "2e040feeae1044d9b763b592d83f829de5b4ec82";
+    hash = "sha256-2lBG+NVgfs8W4ffWt+/lVefOQoCqQRQ7qH4WZNiPTl4=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
