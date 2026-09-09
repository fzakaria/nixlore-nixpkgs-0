From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-kdl: 1.1.0 -> 2.0.0
Date: Wed, 09 Sep 2026 10:05:25 +0000
Message-ID: <561550.patch.5dd19e48d8c7@nixpkgs.nixlore.dev>
In-Reply-To: <561550@nixpkgs.nixlore.dev>
References: <561550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561550/commits/5dd19e48d8c7789d1ab7fc1cb8e7577b4cc1f649
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..0e05749563e6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1594,9 +1594,9 @@
   };
 
   kdl = {
-    version = "1.1.0";
+    version = "2.0.0";
     url = "github:tree-sitter-grammars/tree-sitter-kdl";
-    hash = "sha256-+oJqfbBDbrNS7E+x/QCX9m6FVf0NLw4qWH9n54joJYA=";
+    hash = "sha256-Ot1abHQPNFaXeWzOGNPNe4WTvdFGP8pNuc+tfGlpXEU=";
     meta = {
       license = lib.licenses.mit;
     };
