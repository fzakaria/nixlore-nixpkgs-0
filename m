From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-cmake: 0.7.5 -> 0.7.6
Date: Sat, 31 Oct 2026 13:03:19 +0000
Message-ID: <581401.patch.472329435532@nixpkgs.nixlore.dev>
In-Reply-To: <581401@nixpkgs.nixlore.dev>
References: <581401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581401/commits/472329435532d1651ec5fa72a9075dac4fc80d50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 13eed4ef6a4e..7696912121d0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -318,9 +318,9 @@
   };
 
   cmake = {
-    version = "0.7.5";
+    version = "0.7.6";
     url = "github:uyha/tree-sitter-cmake";
-    hash = "sha256-3WAADzMe4Rfd35M1CZd7wc/hE9ydD+vTKaxtcMsjSWM=";
+    hash = "sha256-bhxVq5Kc5aK9pQjx+zGlnBlXyJqASUrljOJjvEP3u20=";
     meta = {
       license = lib.licenses.mit;
     };
