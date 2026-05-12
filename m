From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-tact: 1.6.0-unstable-2025-05-01 -> 1.6.0-unstable-2026-07-08
Date: Tue, 12 May 2026 04:22:03 +0000
Message-ID: <519247.patch.851c82a210b9@nixpkgs.nixlore.dev>
In-Reply-To: <519247@nixpkgs.nixlore.dev>
References: <519247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519247/commits/851c82a210b9720a71fb44aae1848ff615cb3dcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index de9d58c96f0e..b6798d2144dd 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2647,10 +2647,10 @@
   };
 
   tact = {
-    version = "1.6.0-unstable-2025-05-01";
+    version = "1.6.0-unstable-2026-07-08";
     url = "github:tact-lang/tree-sitter-tact";
-    rev = "a6267c2091ed432c248780cec9f8d42c8766d9ad";
-    hash = "sha256-2AUN/VYor3K0hkneLYa6+LjE+V8EJogFqBTgdfvOiKM=";
+    rev = "1c689f0a8bbe5910db628a62bfc26d37f54bf9be";
+    hash = "sha256-SA33We0hOBc97iBom7m2tBfcquopJs1hi/QsJFb7XBw=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
