From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] electron_45-bin: 45.0.0 -> 45.2.1
Date: Sun, 25 Oct 2026 17:31:30 +0000
Message-ID: <578912.patch.3eb41142dc70@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912/commits/3eb41142dc701bee52a291ced8143668bca8ca2f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.0.0...v45.2.1
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 828be044c691..175f45209a93 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "896c3a50b148e89a158dca08a6996a022ddf39b23aac871e107f5b4087f8caa9",
-            "aarch64-linux": "a80d92b1ad6c111545a12632b8a75cedce614a41866e500810d4050d947f90e9",
-            "headers": "1xwf0ph68l3479v11n2rfzgyg8rfwi81whb10ngbalsc1v2jy68s",
-            "x86_64-linux": "22f6a10bd3f7fef987ddbb379d3375ce664ad0c98a9a50f80c89f1718a0c3e3a"
+            "aarch64-darwin": "a9a1a0a5b64df714957f83467c84823cb34792205922c6f136550b2403605922",
+            "aarch64-linux": "e04e635e7312f4b361664e18319aefddbcaaebfdee9c8d9a521e520aa8d385bb",
+            "headers": "09p97lcjgcdlb71q3b6vmhx9xb8m2wpxhw77pinarjprkrgbldli",
+            "x86_64-linux": "616efc1ae4784af1a4f3f0e8774e73e7030e7bd1708da9d09bcf543dfa499beb"
         },
-        "version": "45.0.0"
+        "version": "45.2.1"
     }
 }
