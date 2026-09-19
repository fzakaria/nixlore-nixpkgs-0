From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-cmake: 0.7.4 -> 0.7.5
Date: Sat, 19 Sep 2026 04:52:57 +0000
Message-ID: <564785.patch.9515578c9967@nixpkgs.nixlore.dev>
In-Reply-To: <564785@nixpkgs.nixlore.dev>
References: <564785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564785/commits/9515578c9967458e9429923155f1bfda9788dd2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 93c9efceec07..0b9866a57f61 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -318,9 +318,9 @@
   };
 
   cmake = {
-    version = "0.7.4";
+    version = "0.7.5";
     url = "github:uyha/tree-sitter-cmake";
-    hash = "sha256-tLC3WHEQS2GqUr+5Q884fc+tDCTxx6Jxg83T9wPlHw4=";
+    hash = "sha256-3WAADzMe4Rfd35M1CZd7wc/hE9ydD+vTKaxtcMsjSWM=";
     meta = {
       license = lib.licenses.mit;
     };
