From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pgn: 1.4.2 -> 1.4.3
Date: Mon, 19 Jan 2026 16:11:54 +0000
Message-ID: <481676.patch.dff11e17edf6@nixpkgs.nixlore.dev>
In-Reply-To: <481676@nixpkgs.nixlore.dev>
References: <481676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481676/commits/dff11e17edf61e5c9c0ea1132d6ba863202a3875
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 048621e7d083..66b929b8df57 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -710,9 +710,9 @@
   };
 
   pgn = {
-    version = "1.4.2";
+    version = "1.4.3";
     url = "github:rolandwalker/tree-sitter-pgn";
-    hash = "sha256-pGUSsmm+YUvfvt5c4tPs6tmEcFh3DZoDtVf+EpFhOo0=";
+    hash = "sha256-7N0irNJt/tiKywUSZAIVt/E1urNXDMG+hYvu+EPpfXA=";
     meta = {
       license = lib.licenses.bsd2;
     };
