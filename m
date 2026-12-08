From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ffmpeg_6: 6.1.6 -> 6.1.7
Date: Tue, 08 Dec 2026 16:51:41 +0000
Message-ID: <599486.patch.649208ea386f@nixpkgs.nixlore.dev>
In-Reply-To: <599486@nixpkgs.nixlore.dev>
References: <599486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599486/commits/649208ea386f29ad0dfdc55fbee0257fc3537310
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 16f407f4b999..21a13e9af3a4 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -21,8 +21,8 @@ let
   };
 
   v6 = {
-    version = "6.1.6";
-    hash = "sha256-7Mu0D9AVR+rVfqtZMmNV9EUNpUyMr09p/PuET0muS0U=";
+    version = "6.1.7";
+    hash = "sha256-eo9lmCC5B1wB6WPC6gw15yIAePJSBb2ru5hsabja+FU=";
   };
 
   v7 = {
