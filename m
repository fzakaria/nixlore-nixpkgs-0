From: "Joey" <joeykerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] we10xos-cursors: update version number
Date: Sat, 03 Jan 2026 00:54:19 +0000
Message-ID: <476444.patch.f4de0d94f59e@nixpkgs.nixlore.dev>
In-Reply-To: <476444@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444/commits/f4de0d94f59e6fc888e0661a584059d76bd961a5
X-GitHub-Login: spjoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/we10xos-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
index 1cd40d2d65cd..2194de6d19b4 100644
--- a/pkgs/by-name/we/we10xos-cursors/package.nix
+++ b/pkgs/by-name/we/we10xos-cursors/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "we10xos-cursors";
-  version = "0-unstable-2026-01-02";
+  version = "0-unstable-2020-11-03";
 
   src = fetchFromGitHub {
     owner = "yeyushengfan258";
