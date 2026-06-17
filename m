From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-t32: 9.0.0 -> 9.0.1
Date: Wed, 17 Jun 2026 09:36:36 +0000
Message-ID: <532598.patch.80bfdc159a13@nixpkgs.nixlore.dev>
In-Reply-To: <532598@nixpkgs.nixlore.dev>
References: <532598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532598/commits/80bfdc159a1383cac8f9f29cd451e6c429ae3708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b6f4ce09d851..135819dd5dc5 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2608,9 +2608,9 @@
   };
 
   t32 = {
-    version = "9.0.0";
+    version = "9.0.1";
     url = "github:xasc/tree-sitter-t32";
-    hash = "sha256-IL+wPbopaiX+pG/9yvkXx0VVPVCSgG05uObw/wsQGAw=";
+    hash = "sha256-7qWKy5ZcAB2VptlVHIGf3qTPmDI7mRdvB8weRvH9mi0=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
