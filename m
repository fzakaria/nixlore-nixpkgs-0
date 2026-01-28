From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readability-cli: 2.4.5-unstable-2026-01-07 -> 2.4.5
Date: Wed, 28 Jan 2026 11:18:22 +0000
Message-ID: <484698.patch.bcff20911f69@nixpkgs.nixlore.dev>
In-Reply-To: <484698@nixpkgs.nixlore.dev>
References: <484698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484698/commits/bcff20911f695dc233a4e1b4204e9d138d2ebaf0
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
