From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ffmpeg_7: 7.1.5 -> 7.1.6
Date: Tue, 08 Dec 2026 16:51:42 +0000
Message-ID: <599486.patch.443675c98814@nixpkgs.nixlore.dev>
In-Reply-To: <599486@nixpkgs.nixlore.dev>
References: <599486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599486/commits/443675c988148f6c6295b912b44babada1c2c20a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 21a13e9af3a4..d6dcddd9b12e 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -26,8 +26,8 @@ let
   };
 
   v7 = {
-    version = "7.1.5";
-    hash = "sha256-DjmW5LeI9OJmPeIh61znAns4+kolxwKguEvKawgxy8I=";
+    version = "7.1.6";
+    hash = "sha256-z/U/7uI3uilwSWoEA6TuyFhEv2HzjyY5WUYSQ0FhxV4=";
   };
 
   v8 = {
