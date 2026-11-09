From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sql: 0.3.11 -> 0.3.13
Date: Mon, 09 Nov 2026 23:07:10 +0000
Message-ID: <585766.patch.9cff0118e5dd@nixpkgs.nixlore.dev>
In-Reply-To: <585766@nixpkgs.nixlore.dev>
References: <585766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585766/commits/9cff0118e5ddd2f1ab1abb76ccf61dae6a01816c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..ebf39be3b226 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2926,9 +2926,9 @@
   };
 
   sql = {
-    version = "0.3.11";
+    version = "0.3.13";
     url = "github:derekstride/tree-sitter-sql";
-    hash = "sha256-efeDAUgCwV9UBXbLyZ1a4Rwcvr/+wke8IzkxRUQnddM=";
+    hash = "sha256-kSNjFlxjjtgKUOaEoB9u0UK5QjRJxwqdlh5WQUYzQg8=";
     generate = true;
     meta = {
       license = lib.licenses.mit;
