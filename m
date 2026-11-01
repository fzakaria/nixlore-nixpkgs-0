From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.10.15 -> 2026.10.29
Date: Sun, 01 Nov 2026 11:20:31 +0000
Message-ID: <581714.patch.74eda19b9aaf@nixpkgs.nixlore.dev>
In-Reply-To: <581714@nixpkgs.nixlore.dev>
References: <581714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581714/commits/74eda19b9aafcca99d391de6e0116663a2b6be90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 13eed4ef6a4e..dc807f811ee0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2923,9 +2923,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.10.15";
+    version = "2026.10.29";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-UZL/JxyxCLCez8A5PPcbA0wNzRENMR4sB1HIxDeO0FY=";
+    hash = "sha256-FfVUU9S6R54tAt4r8P5sC87Kjr5c6ybOshZhquKMYXs=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
