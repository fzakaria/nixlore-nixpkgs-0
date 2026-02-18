From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-openscad: 0-unstable-2025-11-25 -> 0.7.0-unstable-2026-01-26
Date: Wed, 18 Feb 2026 02:57:13 +0000
Message-ID: <491590.patch.b7bc9c6defcd@nixpkgs.nixlore.dev>
In-Reply-To: <491590@nixpkgs.nixlore.dev>
References: <491590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491590/commits/b7bc9c6defcd9b3e5d45c43b7b631873bcc1e2e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..45a780e0a180 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1672,9 +1672,9 @@
   };
 
   openscad = {
-    version = "0-unstable-2025-11-25";
-    url = "github:openscad/tree-sitter-openscad/09ed1478aa98a11df06367e91f2d310e334e39fb";
-    hash = "sha256-tRBUGfcEdEnym1mrpPs7YdWvbBgeLQoZLgb47XtoGd8=";
+    version = "0.7.0-unstable-2026-01-26";
+    url = "github:openscad/tree-sitter-openscad/4f358209e9fcd13a5183daa99ecd3570c8a9a5e6";
+    hash = "sha256-3ecgfKxjqqQwPaPzBZQf0JSs+WrdYgLpLb1kPlYt1oc=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
