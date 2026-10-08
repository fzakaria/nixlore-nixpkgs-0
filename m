From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.9.24 -> 2026.10.8
Date: Thu, 08 Oct 2026 15:20:20 +0000
Message-ID: <571766.patch.cd13a4369c0f@nixpkgs.nixlore.dev>
In-Reply-To: <571766@nixpkgs.nixlore.dev>
References: <571766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571766/commits/cd13a4369c0f20375f5a516830878ba36e25fda3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 0bb9f071739e..f95b9c59b74a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2910,9 +2910,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.9.24";
+    version = "2026.10.8";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-M5PwCbNxs8Ow5YZl178PLJy3Lq9vxm9PEDvsR5UVJHE=";
+    hash = "sha256-PhNHsWjqTmchRH+noVQcwCFNNyA6/RvPiwDDquBuQFo=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
