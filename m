From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-sitter-grammars.tree-sitter-just: 2025-01-05 -> 2026-03-15
Date: Thu, 19 Mar 2026 16:42:23 +0000
Message-ID: <501353.patch.b2ff5708edce@nixpkgs.nixlore.dev>
In-Reply-To: <501353@nixpkgs.nixlore.dev>
References: <501353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501353/commits/b2ff5708edce7727da36f6791f79d637a2242cd8
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index beab73cbbbeb..d3b419613988 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1329,10 +1329,10 @@
   };
 
   just = {
-    version = "0-unstable-2025-01-05";
+    version = "0-unstable-2026-03-15";
     url = "github:casey/tree-sitter-just";
-    rev = "bb0c898a80644de438e6efe5d88d30bf092935cd";
-    hash = "sha256-FwEuH/2R745jsuFaVGNeUTv65xW+MPjbcakRNcAWfZU=";
+    rev = "d9da862c156020c1a83d3c6ccdda32be6d8a5d4a";
+    hash = "sha256-YV+vab/QqGHVPV1e3wjd0w1nFskJEIU4ukq/yIlojk0=";
     meta = {
       license = lib.licenses.asl20;
     };
