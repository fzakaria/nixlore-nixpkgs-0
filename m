From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tcl: 0-unstable-2026-08-05 -> 0-unstable-2026-11-09
Date: Fri, 20 Nov 2026 21:40:53 +0000
Message-ID: <591015.patch.528a1261240f@nixpkgs.nixlore.dev>
In-Reply-To: <591015@nixpkgs.nixlore.dev>
References: <591015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591015/commits/528a1261240f631550b790e0a8cee94ea7987e47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..1a17a77977a3 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3113,10 +3113,10 @@
   };
 
   tcl = {
-    version = "0-unstable-2026-08-05";
+    version = "0-unstable-2026-11-09";
     url = "github:tree-sitter-grammars/tree-sitter-tcl";
-    rev = "850a72ab6436e06645b33b11cfa60cbdb04b1f01";
-    hash = "sha256-ay0MMCB4MRzS8eV+ZnpD37udkiL6GVDLgI90Q+2gjdM=";
+    rev = "90e87ed495a04fd0bf18db4be12b7033cd7402f6";
+    hash = "sha256-ZKGomeCp1skvj7ES0LWuGvcnjTwTCLcSLMoKHFhygzs=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
