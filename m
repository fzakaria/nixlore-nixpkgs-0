From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pkl: 0.20.0-unstable-2026-02-24 -> 0.20.0-unstable-2026-06-11
Date: Fri, 06 Mar 2026 00:21:42 +0000
Message-ID: <497032.patch.f695eb657b40@nixpkgs.nixlore.dev>
In-Reply-To: <497032@nixpkgs.nixlore.dev>
References: <497032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497032/commits/f695eb657b4040804d594f426df6e9ee5dd211fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b6f4ce09d851..1d05eddf56f0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2009,10 +2009,10 @@
   };
 
   pkl = {
-    version = "0.20.0-unstable-2026-02-24";
+    version = "0.20.0-unstable-2026-06-11";
     url = "github:apple/tree-sitter-pkl";
-    rev = "a02fc36f6001a22e7fdf35eaabbadb7b39c74ba5";
-    hash = "sha256-t+N4oxqZpzm3qHkbjUVyGzeVS56u1oFVx0MtgTBe0bk=";
+    rev = "90b64cb6e563bcc96552490ccd40667418c65cdc";
+    hash = "sha256-sunORGHH/yzrqKZcByU6hs6PzsLr2rdi3ph4FBceyLk=";
     meta = {
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
