From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-htmldjango: 1.0.0-unstable-2025-04-16 -> 0-unstable-2026-05-17
Date: Tue, 12 May 2026 05:26:34 +0000
Message-ID: <519260.patch.2a29b36c72c7@nixpkgs.nixlore.dev>
In-Reply-To: <519260@nixpkgs.nixlore.dev>
References: <519260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519260/commits/2a29b36c72c79aa9ae3f191d39df292ba275d566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index ac828b09fd5e..65afa151cb84 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1149,10 +1149,10 @@
   };
 
   htmldjango = {
-    version = "1.0.0-unstable-2025-04-16";
+    version = "0-unstable-2026-05-17";
     url = "github:interdependence/tree-sitter-htmldjango";
-    rev = "3a643167ad9afac5d61e092f08ff5b054576fadf";
-    hash = "sha256-sQV7olTaQ68wixzvKV44myVvDUXXjBZh9N3jvDFUSvE=";
+    rev = "a10318892603d9a0b925df7cc7771a840304b997";
+    hash = "sha256-tFcdc2fd+oEVtB2ccKRHppMkxf1bPorKWRgfn5xZoaw=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
