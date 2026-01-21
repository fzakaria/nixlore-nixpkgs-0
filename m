From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readability-cli: 2.4.5-unstable-2026-01-07 -> 2.4.5
Date: Wed, 21 Jan 2026 18:10:52 +0000
Message-ID: <482371.patch.85271cd8cd23@nixpkgs.nixlore.dev>
In-Reply-To: <482371@nixpkgs.nixlore.dev>
References: <482371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482371/commits/85271cd8cd23804b2e88292a7df401b46947e450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readability-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readability-cli/package.nix b/pkgs/by-name/re/readability-cli/package.nix
index a3d411d3d16c..a424d810f95d 100644
--- a/pkgs/by-name/re/readability-cli/package.nix
+++ b/pkgs/by-name/re/readability-cli/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "readability-cli";
-  version = "2.4.5-unstable-2026-01-07";
+  version = "2.4.5";
 
   src = fetchFromGitLab {
     owner = "gardenappl";
