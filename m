From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-php: 0.24.2 -> 0.25.2
Date: Fri, 25 Sep 2026 00:54:24 +0000
Message-ID: <566689.patch.bcfc3cc21abe@nixpkgs.nixlore.dev>
In-Reply-To: <566689@nixpkgs.nixlore.dev>
References: <566689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566689/commits/bcfc3cc21abe3e91a31270c84ad201fc3cb8a3d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..a436bd814b5d 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2262,9 +2262,9 @@
   };
 
   php = {
-    version = "0.24.2";
+    version = "0.25.2";
     url = "github:tree-sitter/tree-sitter-php";
-    hash = "sha256-jI7yzcoHS/tNxUqJI4aD1rdEZV3jMn1GZD0J+81Dyf0=";
+    hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
     meta = {
       license = lib.licenses.mit;
     };
