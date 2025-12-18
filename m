From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-clojure: 0-unstable-2025-08-26 -> 0.0.13-unstable-2025-08-26
Date: Thu, 18 Dec 2025 12:39:10 +0000
Message-ID: <472007.patch.1ec28faf1e00@nixpkgs.nixlore.dev>
In-Reply-To: <472007@nixpkgs.nixlore.dev>
References: <472007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472007/commits/1ec28faf1e00ae58876f1a423af3b3a02cf4ffd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..8bd8884f7f7f 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -42,7 +42,7 @@
   };
 
   clojure = {
-    version = "0-unstable-2025-08-26";
+    version = "0.0.13-unstable-2025-08-26";
     url = "github:sogaiu/tree-sitter-clojure/e43eff80d17cf34852dcd92ca5e6986d23a7040f";
     hash = "sha256-jokekIuuQLx5UtuPs4XAI+euispeFCwSQByVKVelrC4=";
   };
