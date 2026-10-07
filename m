From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pkl: 0.21.0-unstable-2026-09-25 -> 0.21.0-unstable-2026-10-01
Date: Wed, 07 Oct 2026 12:53:52 +0000
Message-ID: <571309.patch.5a2eb7d3825f@nixpkgs.nixlore.dev>
In-Reply-To: <571309@nixpkgs.nixlore.dev>
References: <571309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571309/commits/5a2eb7d3825f0cc3f3eb947c6179cbd5de8e4607
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 0bb9f071739e..116ab2fea270 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2290,10 +2290,10 @@
   };
 
   pkl = {
-    version = "0.21.0-unstable-2026-09-25";
+    version = "0.21.0-unstable-2026-10-01";
     url = "github:apple/tree-sitter-pkl";
-    rev = "c95d8284940f5e1da2cd0d8f1ee45d7ef9ef75d1";
-    hash = "sha256-dnGqTZ7Kga1sIJkzRSbqkhvIrPJMxOEhHnDKJuLyudM=";
+    rev = "c837eff683d62f3cb5e6309b44c257640f202d4b";
+    hash = "sha256-wV0UzT1GB/sWlDTGK7Sij/eIBYIu4vM7O5zKf/Qde8g=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
