From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-unison: 2.1.3-unstable-2026-02-27 -> test-202601281012-unstable-2026-10-19
Date: Thu, 28 May 2026 23:20:07 +0000
Message-ID: <525384.patch.7c37b67b00f5@nixpkgs.nixlore.dev>
In-Reply-To: <525384@nixpkgs.nixlore.dev>
References: <525384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525384/commits/7c37b67b00f50d1cfbbe2fbb489e5fa800180854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 13eed4ef6a4e..904e61a8bf7a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3323,10 +3323,10 @@
   };
 
   unison = {
-    version = "2.1.3-unstable-2026-02-27";
+    version = "test-202601281012-unstable-2026-10-19";
     url = "github:kylegoetz/tree-sitter-unison";
-    rev = "10365cc70ab2b2de85ea7ab35cf6b7636c36ce8b";
-    hash = "sha256-l6X2x5lGlUhyf6Pr6lWd4aWacz7vmvtHVyM4qqPO8zg=";
+    rev = "bd385224a50baa039d0390fc749be0a0a3071b75";
+    hash = "sha256-e4N12UsSnFvhYQjtltyfFpxERcI4dyQapggf4w7WTNM=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
