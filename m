From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pod: 1.0.0-unstable-2026-03-23 -> 1.1.0-unstable-2026-05-31
Date: Wed, 13 May 2026 02:17:10 +0000
Message-ID: <519618.patch.1056b0cf8b56@nixpkgs.nixlore.dev>
In-Reply-To: <519618@nixpkgs.nixlore.dev>
References: <519618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519618/commits/1056b0cf8b5645e2b62da5fca1da21bb68a0d62d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 7d56da69a556..99bdc78b6b83 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2035,10 +2035,10 @@
   };
 
   pod = {
-    version = "1.0.0-unstable-2026-03-23";
+    version = "1.1.0-unstable-2026-05-31";
     url = "github:tree-sitter-perl/tree-sitter-pod/release";
-    rev = "3f15a3f11b422753fbf985190dceacb4bbf80ecf";
-    hash = "sha256-Yu6sK+tGtFVgAZUE3pfoMLzMNwxQQuQu/ZtrM45tNHs=";
+    rev = "cd1931314beafeebc957964c65802961e283411e";
+    hash = "sha256-fKHVcAEuEqFtzPvS6aV7qfOQfpDPOb8MWx0sPPw9/SY=";
 
     meta = {
       license = lib.licenses.artistic2;
