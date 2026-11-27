From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-static-sites-client: 0-unstable-2025-07-21 -> 0-unstable-2026-10-29
Date: Fri, 27 Nov 2026 17:57:37 +0000
Message-ID: <594281.patch.b1c516fa80ff@nixpkgs.nixlore.dev>
In-Reply-To: <594281@nixpkgs.nixlore.dev>
References: <594281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594281/commits/b1c516fa80ffe10ea937ad3509d06839b04eaf87
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f98612bf313c46d08ba6421f6bb473cc105eff6)
---
 .../azure-static-sites-client/versions.json   | 49 +++++++++----------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/az/azure-static-sites-client/versions.json b/pkgs/by-name/az/azure-static-sites-client/versions.json
index 751a06041877..d70379e4ac33 100644
--- a/pkgs/by-name/az/azure-static-sites-client/versions.json
+++ b/pkgs/by-name/az/azure-static-sites-client/versions.json
@@ -1,60 +1,59 @@
 [
   {
     "version": "latest",
-    "buildId": "694f9b1be52be00b1b4cde5deb5bb4994154f9b6",
-    "publishDate": "2025-07-21T07:21:52.0658686Z",
+    "buildId": "a58ffd5ddfced557500b295844f2490acc313951",
+    "publishDate": "2026-10-29T00:15:31.2576096Z",
     "files": {
       "linux-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/linux/StaticSitesClient",
-        "sha": "3fdeaa74fff3e8136fa95f994761559b48900f094214dc81c98f825de506a398"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/linux/StaticSitesClient",
+        "sha": "0a3c8166b05fa427ed57386d9ba3d82d4f3f3e4f66fabc26c1f934fa705458fa"
       },
       "win-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/windows/StaticSitesClient.exe",
-        "sha": "f55f0efd65b1b401b4ee0197143da4e16c87ff7f541b2bf5b094fcc8e3443dfe"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/windows/StaticSitesClient.exe",
+        "sha": "76fcf16ff5377a30be0e0e691a50b384509a836264904c610d0ace05893b0677"
       },
       "osx-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/macOS/StaticSitesClient",
-        "sha": "0412544daa8522aafeaa495e03fad3a6530b5e121959624de4c115f76018cae9"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/macOS/StaticSitesClient",
+        "sha": "09f0d5930e68905ce4b9eed085c144e9f06e47c4057e979cd20bc6d77506e2ea"
       }
     }
   },
   {
     "version": "stable",
-    "buildId": "694f9b1be52be00b1b4cde5deb5bb4994154f9b6",
-    "publishDate": "2025-07-21T07:21:52.0658686Z",
+    "buildId": "a58ffd5ddfced557500b295844f2490acc313951",
+    "publishDate": "2026-10-29T00:15:31.2576096Z",
     "files": {
       "linux-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/linux/StaticSitesClient",
-        "sha": "3fdeaa74fff3e8136fa95f994761559b48900f094214dc81c98f825de506a398"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/linux/StaticSitesClient",
+        "sha": "0a3c8166b05fa427ed57386d9ba3d82d4f3f3e4f66fabc26c1f934fa705458fa"
       },
       "win-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/windows/StaticSitesClient.exe",
-        "sha": "f55f0efd65b1b401b4ee0197143da4e16c87ff7f541b2bf5b094fcc8e3443dfe"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/windows/StaticSitesClient.exe",
+        "sha": "76fcf16ff5377a30be0e0e691a50b384509a836264904c610d0ace05893b0677"
       },
       "osx-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/694f9b1be52be00b1b4cde5deb5bb4994154f9b6/macOS/StaticSitesClient",
-        "sha": "0412544daa8522aafeaa495e03fad3a6530b5e121959624de4c115f76018cae9"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/a58ffd5ddfced557500b295844f2490acc313951/macOS/StaticSitesClient",
+        "sha": "09f0d5930e68905ce4b9eed085c144e9f06e47c4057e979cd20bc6d77506e2ea"
       }
     }
   },
   {
     "version": "backup",
-    "buildId": "53b7d0e07fe5c34bf68929fab92f87ce910288dc",
-    "publishDate": "2024-10-24T20:43:23.5850191Z",
+    "buildId": "134664351bac2104cb9ec773226e5b3fc265675d",
+    "publishDate": "2026-09-28T07:54:47.0425811Z",
     "files": {
       "linux-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/53b7d0e07fe5c34bf68929fab92f87ce910288dc/linux/StaticSitesClient",
-        "sha": "66fca4b42cbc64d451097931ca4ed75649233bd818f97f0c3f6d1d75cff61413"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/134664351bac2104cb9ec773226e5b3fc265675d/linux/StaticSitesClient",
+        "sha": "638cde5d1a249355e72c891a372953a84d09f897fa47691d81bc45ca8fc615b9"
       },
       "win-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/53b7d0e07fe5c34bf68929fab92f87ce910288dc/windows/StaticSitesClient.exe",
-        "sha": "fc949fb19d29cce1e8b74cf1e2c31706426d46b3e03d830d601524cee63faa0b"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/134664351bac2104cb9ec773226e5b3fc265675d/windows/StaticSitesClient.exe",
+        "sha": "c6e7332c35549990330299aaacd85e911d6770ea4b253b9da64a6ca8d9e3f02b"
       },
       "osx-x64": {
-        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/53b7d0e07fe5c34bf68929fab92f87ce910288dc/macOS/StaticSitesClient",
-        "sha": "89ec4fe61217325e89ed849a564ffe4cc51b61c325abdca82e8e441a4959ec92"
+        "url": "https://swalocaldeployv2-bndtgugjgqc3dhdx.b01.azurefd.net/downloads/134664351bac2104cb9ec773226e5b3fc265675d/macOS/StaticSitesClient",
+        "sha": "03387f4f8d5b04b4e20214499c0c884ec138e3bd6adc4fbd0e5ff27da54b3227"
       }
     }
   }
 ]
-
