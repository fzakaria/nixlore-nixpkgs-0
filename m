From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.8.27 -> 2026.9.24
Date: Mon, 07 Sep 2026 03:31:00 +0000
Message-ID: <560758.patch.690e4593bd05@nixpkgs.nixlore.dev>
In-Reply-To: <560758@nixpkgs.nixlore.dev>
References: <560758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560758/commits/690e4593bd05bebb808fb01c3ee070ab3bc35996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 0b9866a57f61..cf1f12199f9a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2910,9 +2910,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.8.27";
+    version = "2026.9.24";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-yTdEinKdEmWPiw6+fBq15tXe8GsoC7PFk2pVaDSFCYA=";
+    hash = "sha256-M5PwCbNxs8Ow5YZl178PLJy3Lq9vxm9PEDvsR5UVJHE=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
