From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comet-gog: 0.4.0 -> 0.4.1
Date: Sat, 07 Nov 2026 07:04:08 +0000
Message-ID: <584315.patch.1c0fc6ecec46@nixpkgs.nixlore.dev>
In-Reply-To: <584315@nixpkgs.nixlore.dev>
References: <584315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584315/commits/1c0fc6ecec46fa964de2b9d25fbf2127b0a1c0be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 1daf2a2e1607..bfaa5280ef7f 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -16,9 +16,9 @@
 let
   versionInfoTable = {
     "latest" = {
-      version = "0.4.0";
-      srcHash = "sha256-FewXNGhEjqj8mvzaRCqsgejzwnTlCUdRJPuoYg8IuK0=";
-      cargoHash = "sha256-GVXvUsKt314svSeP78+eXt7LoVzI5c/qbvOeQPFHn3o=";
+      version = "0.4.1";
+      srcHash = "sha256-NK3td9huujLM2sSU/gMPV0Bak+i+6BDwre/z/JNlR1M=";
+      cargoHash = "sha256-iOG52ZT1oRjqUVd81UhRdXUgDkIky0qrboZfVJjuoSk=";
     };
     # version pin that is compatible with heroic
     "heroic" = {
