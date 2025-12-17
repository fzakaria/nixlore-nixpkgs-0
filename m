From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-hcl: 1.1.0 -> 1.2.0
Date: Wed, 17 Dec 2025 19:31:40 +0000
Message-ID: <471772.patch.84aa72993277@nixpkgs.nixlore.dev>
In-Reply-To: <471772@nixpkgs.nixlore.dev>
References: <471772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471772/commits/84aa72993277a73823fdcf517feaa0a7fe235d50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index be4d342ccc43..72ed0010fd06 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -390,9 +390,9 @@
   };
 
   hcl = {
-    version = "1.1.0";
+    version = "1.2.0";
     url = "github:tree-sitter-grammars/tree-sitter-hcl";
-    hash = "sha256-saVKSYUJY7OuIuNm9EpQnhFO/vQGKxCXuv3EKYOJzfs=";
+    hash = "sha256-Kq0KtkF6xtZcN2s8KzYGyguJH2iOTlA2WRytZ+KGTUE=";
     meta = {
       license = lib.licenses.asl20;
     };
