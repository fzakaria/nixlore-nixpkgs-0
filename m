From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ffmpeg_4: 4.4.8 -> 4.4.9
Date: Tue, 08 Dec 2026 16:51:40 +0000
Message-ID: <599486.patch.709939953562@nixpkgs.nixlore.dev>
In-Reply-To: <599486@nixpkgs.nixlore.dev>
References: <599486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599486/commits/7099399535624c8d4ac444405f68f25cb15334ed
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index ad151438d795..16f407f4b999 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -16,8 +16,8 @@ let
     );
 
   v4 = {
-    version = "4.4.8";
-    hash = "sha256-byCiCiuwrikID6hCe0CD2KyPVUYuGmas5Zs0fd6dJRQ=";
+    version = "4.4.9";
+    hash = "sha256-wFd4T7ZShEen6qC+ncGDMXtb62XJV+GlTxriT8Y/nmQ=";
   };
 
   v6 = {
