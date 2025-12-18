From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tsq: 0-unstable-2024-02-24 -> 0.19.0-unstable-2024-02-24
Date: Thu, 18 Dec 2025 15:20:21 +0000
Message-ID: <472075.patch.269c2bdd2c7c@nixpkgs.nixlore.dev>
In-Reply-To: <472075@nixpkgs.nixlore.dev>
References: <472075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472075/commits/269c2bdd2c7cc8fc8856495fe6fccaecbd1510d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..278e730401ba 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -703,7 +703,7 @@
   };
 
   tsq = {
-    version = "0-unstable-2024-02-24";
+    version = "0.19.0-unstable-2024-02-24";
     url = "github:tree-sitter/tree-sitter-tsq/49da6de661be6a07cb51018880ebe680324e7b82";
     hash = "sha256-md4xynJx9F/l6N+JZYU8CLXmz50fV13L8xGJVUqk6do=";
   };
