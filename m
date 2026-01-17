From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantomas: 7.0.3 -> 7.0.6
Date: Sat, 17 Jan 2026 10:40:07 +0000
Message-ID: <480980.patch.e22a0837fb1f@nixpkgs.nixlore.dev>
In-Reply-To: <480980@nixpkgs.nixlore.dev>
References: <480980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480980/commits/e22a0837fb1f7a915a7ae1f3bd6e110fa87ad963
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fantomas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index 6bb2fccf315b..40e5053e613c 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "fantomas";
-  version = "7.0.3";
+  version = "7.0.6";
 
-  nugetHash = "sha256-0XlfV7SxXPDnk/CjkUesJSaH0cxlNHJ+Jj86zNUhkNA=";
+  nugetHash = "sha256-DWGyesmP5bCO/hMNlo19DRkoCBC64l/K9DNiWbaDeg4=";
 
   meta = {
     description = "F# source code formatter";
