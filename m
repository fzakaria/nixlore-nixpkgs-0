From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-matlab: 1.3.1-unstable-2026-08-26 -> 1.3.4-unstable-2026-11-20
Date: Wed, 11 Nov 2026 15:05:25 +0000
Message-ID: <586761.patch.bf2acb1a697e@nixpkgs.nixlore.dev>
In-Reply-To: <586761@nixpkgs.nixlore.dev>
References: <586761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586761/commits/bf2acb1a697e3abb1a611ad54ebbc695504e7a03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..649620623fbe 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1871,10 +1871,10 @@
   };
 
   matlab = {
-    version = "1.3.1-unstable-2026-08-26";
+    version = "1.3.4-unstable-2026-11-20";
     url = "github:acristoffers/tree-sitter-matlab";
-    rev = "f03d0347acd8bb05d4edd8c845ac1718729e1fad";
-    hash = "sha256-WfBh8/wWfpUFjH/VdGuVqWDGrvmvmFRW7lTbMCjWJ6U=";
+    rev = "1bdb8cf5e73620892a199f659ceb9c06d02e4b2f";
+    hash = "sha256-XY+ssw17LFZbwreI4pNRy7mr3quiYDagCClLJauUAQE=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
