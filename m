From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tiger: 0-unstable-2025-03-13 -> 0.3.0-unstable-2025-03-13
Date: Thu, 18 Dec 2025 14:35:28 +0000
Message-ID: <472046.patch.44d07d2cd83a@nixpkgs.nixlore.dev>
In-Reply-To: <472046@nixpkgs.nixlore.dev>
References: <472046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472046/commits/44d07d2cd83a996ebb3c82f5ba5f18718aa14e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 5adf5f2b26a4..ab607a95147c 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -676,7 +676,7 @@
   };
 
   tiger = {
-    version = "0-unstable-2025-03-13";
+    version = "0.3.0-unstable-2025-03-13";
     url = "github:ambroisie/tree-sitter-tiger/4a77b2d7a004587646bddc4e854779044b6db459";
     hash = "sha256-jLdJ3nLShoBxVCcUbnaswYG5d4UU8aaE1xexb2LnmTQ=";
   };
