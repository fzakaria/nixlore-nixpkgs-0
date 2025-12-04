From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] element-desktop: 1.12.4 -> 1.12.6
Date: Thu, 04 Dec 2025 15:34:07 +0000
Message-ID: <467855.patch.cce204f96d8f@nixpkgs.nixlore.dev>
In-Reply-To: <467855@nixpkgs.nixlore.dev>
References: <467855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467855/commits/cce204f96d8f5b8043238084c112e668445f6bbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.12.5
Changelog: https://github.com/element-hq/element-desktop/compare/v1.12.4...v1.12.6

(cherry picked from commit d1bc225b837f621fa9bfc804886cc8f43fa05851)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index 39f5b44f814c..ae3089d89bb3 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.12.4";
+  "version" = "1.12.6";
   "hashes" = {
-    "desktopSrcHash" = "sha256-6fgbwLccILdb1iCcLrKauBzWMjMAZQgKo09gZhJB9Gk=";
-    "desktopYarnHash" = "sha256-7eYmz298m6ceREcaAo9CSMMFC3fB/ZC1+ArPb9pqc0o=";
+    "desktopSrcHash" = "sha256-3CuEFbota6MPVLPeHkXgtb0OmDW91w08+XVnT3mDHaI=";
+    "desktopYarnHash" = "sha256-SPXbp+6zmwXD0uN4ByV6kIni+DGQT8evYMioH1NZJVU=";
   };
 }
