From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-ghostty: 1.3.1-unstable-2026-07-07 -> 1.3.1-unstable-2026-08-23
Date: Thu, 27 Aug 2026 02:50:03 +0000
Message-ID: <556897.patch.b60108771536@nixpkgs.nixlore.dev>
In-Reply-To: <556897@nixpkgs.nixlore.dev>
References: <556897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556897/commits/b6010877153677faea907972b34f4c3b41ed25f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9872efd70681..f18d59201c59 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -907,10 +907,10 @@
   };
 
   ghostty = {
-    version = "1.3.1-unstable-2026-07-07";
+    version = "1.3.1-unstable-2026-08-23";
     url = "github:bezhermoso/tree-sitter-ghostty";
-    rev = "1f47dfd4da0faab5321b47518ce2faa4be163580";
-    hash = "sha256-tpTm4e3f+hjy9Mi91fSm1qojJLB6A8KsN/iEsiOdxsw=";
+    rev = "a2075c3761a41449bb4faf69794c902dfef6d70e";
+    hash = "sha256-p1zAClid50miSiBHur9NvCCUWjgiDvrhN75sREkRLHs=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
