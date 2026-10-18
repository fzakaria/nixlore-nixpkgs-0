From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-hurl: 1.7.0 -> 1.8.0
Date: Sun, 18 Oct 2026 04:31:28 +0000
Message-ID: <575485.patch.3d97482d1510@nixpkgs.nixlore.dev>
In-Reply-To: <575485@nixpkgs.nixlore.dev>
References: <575485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575485/commits/3d97482d1510e8046b20f2db2754964bb9651c0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index c87a1b28382f..f100e8370dcb 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1362,9 +1362,9 @@
   };
 
   hurl = {
-    version = "1.7.0";
+    version = "1.8.0";
     url = "github:pfeiferj/tree-sitter-hurl";
-    hash = "sha256-sQjjx3DGfi0l8/XNOIoyFYAcDpaQOkD4Ics3g6vkgjM=";
+    hash = "sha256-3CUxaokNyayxxZ8u2LVXBmaiVuzCJL5UarE/cKlYVZw=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
