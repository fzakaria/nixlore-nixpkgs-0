From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-d: 0.8.2-unstable-2025-06-29 -> 0.9.1-unstable-2026-06-19
Date: Tue, 12 May 2026 05:01:28 +0000
Message-ID: <519256.patch.f9d58300191e@nixpkgs.nixlore.dev>
In-Reply-To: <519256@nixpkgs.nixlore.dev>
References: <519256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519256/commits/f9d58300191ed7d50fcee6a7b9c6abab6ee77e94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index d2a78b5b174b..7df46d782764 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -399,10 +399,10 @@
   };
 
   d = {
-    version = "0.8.2-unstable-2025-06-29";
+    version = "0.9.1-unstable-2026-06-19";
     url = "github:gdamore/tree-sitter-d";
-    rev = "fb028c8f14f4188286c2eef143f105def6fbf24f";
-    hash = "sha256-Xi8out5j4L5pAArA9zmLA7aGhma++G+AaVLgFW+TEAo=";
+    rev = "64f27931b4e6fdd75af1102c79bacbca68a8dacc";
+    hash = "sha256-LNEFFoN9lA3fBgzBDrv3NdADS5UIQYHq851KePl6siE=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
