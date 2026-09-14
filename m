From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tcl: 0-unstable-2025-05-14 -> 0-unstable-2026-08-05
Date: Mon, 14 Sep 2026 02:01:10 +0000
Message-ID: <563060.patch.febb643e21cf@nixpkgs.nixlore.dev>
In-Reply-To: <563060@nixpkgs.nixlore.dev>
References: <563060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563060/commits/febb643e21cf4cf77ab6f13fdeaaa6c548a24a30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..f9f833af0113 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3086,10 +3086,10 @@
   };
 
   tcl = {
-    version = "0-unstable-2025-05-14";
+    version = "0-unstable-2026-08-05";
     url = "github:tree-sitter-grammars/tree-sitter-tcl";
-    rev = "8f11ac7206a54ed11210491cee1e0657e2962c47";
-    hash = "sha256-JrGSHGolf7OhInxotXslw1QXxJscl+bXCxZPYJeBfTY=";
+    rev = "850a72ab6436e06645b33b11cfa60cbdb04b1f01";
+    hash = "sha256-ay0MMCB4MRzS8eV+ZnpD37udkiL6GVDLgI90Q+2gjdM=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
