From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] electron-source.electron_44: 44.3.0 -> 44.4.1
Date: Fri, 09 Oct 2026 08:28:01 +0000
Message-ID: <572052.patch.6f56ac2e2ca9@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/6f56ac2e2ca9208bb5e244e4cb6b0692a74a249e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.3.0...v44.4.1

(cherry picked from commit 9369bd6c1ca6ed477040f2d4c11c73b7d86a248f)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6de7e165053e..1c4ed5a38350 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2908,10 +2908,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-Gu54g5p/RZGZXsMSK8yKGoT5xYTK5zvBrM69AEQjwb0=",
+                    "hash": "sha256-G1FHSkpXicBtYu0tuA9gR7roPQjmKiyhKF8ODTWEw5Q=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.3.0"
+                    "tag": "v44.4.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3261,10 +3261,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-X7aZh0QOm79anmh77QRiHGRSi8TERuWnWXrcPqDYPjY=",
+                    "hash": "sha256-D0Emw+F+8fz41onhxfiCQuxEQx+4jjsT7Ym2mqrKkRI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.20.0"
+                    "tag": "v24.21.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4294,7 +4294,7 @@
             }
         },
         "modules": "149",
-        "node": "24.20.0",
-        "version": "44.3.0"
+        "node": "24.21.0",
+        "version": "44.4.1"
     }
 }
