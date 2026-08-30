From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-c3: 0.11.0 -> 13.0.1
Date: Sun, 30 Aug 2026 02:49:04 +0000
Message-ID: <557892.patch.6cce651ceeed@nixpkgs.nixlore.dev>
In-Reply-To: <557892@nixpkgs.nixlore.dev>
References: <557892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557892/commits/6cce651ceeedb85bf77de011c61df2ef62631848
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..cb5d544a6cb3 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -220,9 +220,9 @@
   };
 
   c3 = {
-    version = "0.11.0";
+    version = "13.0.1";
     url = "github:c3lang/tree-sitter-c3";
-    hash = "sha256-EADHh63Sf4VlffQX3gH/9kodiws4lQsG+cyMwg1dFp8=";
+    hash = "sha256-co4N9WsPwWBep0xcbqKC7KDCSP/xy9FZE+zze60t42Y=";
     excludeBrokenTreeSitterJson = true;
     meta.license = lib.licenses.mit;
   };
