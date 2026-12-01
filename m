From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtexprintf: 1.31 -> .1.31
Date: Tue, 01 Dec 2026 02:10:10 +0000
Message-ID: <595908.patch.dc703d1d76ca@nixpkgs.nixlore.dev>
In-Reply-To: <595908@nixpkgs.nixlore.dev>
References: <595908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595908/commits/dc703d1d76caa9b083e6df75d182d853ec3ae486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtexprintf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
index b77c26960544..872b764f3c8d 100644
--- a/pkgs/by-name/li/libtexprintf/package.nix
+++ b/pkgs/by-name/li/libtexprintf/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtexprintf";
-  version = "1.31";
+  version = ".1.31";
   __structuredAttrs = true;
   strictDeps = true;
 
