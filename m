From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg_8: 8.1.2 -> 8.1.3
Date: Sun, 27 Sep 2026 14:04:05 +0000
Message-ID: <567509.patch.1e14d5689601@nixpkgs.nixlore.dev>
In-Reply-To: <567509@nixpkgs.nixlore.dev>
References: <567509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567509/commits/1e14d5689601f10fb3f8134e8d0fd348ec3ad0ea
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index a15119c1918f..ad151438d795 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -31,8 +31,8 @@ let
   };
 
   v8 = {
-    version = "8.1.2";
-    hash = "sha256-wJ3c8VVo/tK84K7bKYs/UWcln4mSO+tf/w5NLNjKhiI=";
+    version = "8.1.3";
+    hash = "sha256-i2R/HKonZwmkqWWy2U5eY5zSMx1rPkXNHPljN3qUiKQ=";
   };
 
   v9 = {
