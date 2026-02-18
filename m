From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-matlab: 0-unstable-2025-11-22 -> 1.3.0-unstable-2026-02-04
Date: Wed, 18 Feb 2026 02:52:25 +0000
Message-ID: <491585.patch.19da998cde1b@nixpkgs.nixlore.dev>
In-Reply-To: <491585@nixpkgs.nixlore.dev>
References: <491585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491585/commits/19da998cde1b181fd9674dbcb4b46783c27a3622
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d17653b7d2b8..3497328e5f67 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1471,9 +1471,9 @@
   };
 
   matlab = {
-    version = "0-unstable-2025-11-22";
-    url = "github:acristoffers/tree-sitter-matlab/1bccabdbd420a9c3c3f96f36d7f9e65b3d9c88ef";
-    hash = "sha256-V7GOXiR//JgxjTOxRi+PpfRGvunX4r3C0Bu1CrN+/K4=";
+    version = "1.3.0-unstable-2026-02-04";
+    url = "github:acristoffers/tree-sitter-matlab/574dde565caddf8cf44eec7df3cb89eb96053ed7";
+    hash = "sha256-gDecX1QrM6VhR/bIcHMtm7qBcmKq9KPu1OPbo0zCO1A=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
