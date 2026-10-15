From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-cue: 0.1.0 -> 0.2.0
Date: Thu, 15 Oct 2026 15:20:10 +0000
Message-ID: <574501.patch.beeec0a53c54@nixpkgs.nixlore.dev>
In-Reply-To: <574501@nixpkgs.nixlore.dev>
References: <574501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574501/commits/beeec0a53c5420b82c4ee09bd98e58a9144ae378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index c87a1b28382f..3665969746cc 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -416,9 +416,9 @@
   };
 
   cue = {
-    version = "0.1.0";
+    version = "0.2.0";
     url = "github:eonpatapon/tree-sitter-cue";
-    hash = "sha256-ujSBOwOnjsKuFhHtt4zvj90VcQsak8mEcWYJ0e5/mKc=";
+    hash = "sha256-pi4q9j5DLp3Fi+jW10UKK667waoIU60FEZKfgJWtumI=";
     meta = {
       license = lib.licenses.mit;
     };
