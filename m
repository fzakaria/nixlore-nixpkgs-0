From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/43] electron_43-bin: 43.7.2 -> 43.7.5
Date: Mon, 14 Sep 2026 14:35:36 +0000
Message-ID: <563238.patch.2a4393c912ae@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/2a4393c912ae47526cff9df82151058601381799
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.2...v43.7.5
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index daf735604471..8355822b7079 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "0cf17a94bb59fceb85f2186dea3556a29b6fe9feac469f9d22e3964c81951d92",
-            "aarch64-linux": "78a88bd13602f07636ee8a966782697eb1de7382cb295619941e83085f08202f",
-            "armv7l-linux": "8f16cd54152b3dae74f9c1e651c864660661027afd7291a473242ff856264c4c",
-            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
-            "x86_64-linux": "93d9804bd364e495cc6be7a3138801a046a44d33d60930ba0d68037535c09c89"
+            "aarch64-darwin": "4ddb8717f3c9ade6c5b8a86f0f2b9648067108de93f9a1e7fd6a9ffcf06692ac",
+            "aarch64-linux": "0e8017c56a243deed2510467e5de4be17a2c0634eb017429851ad026551e28ec",
+            "armv7l-linux": "1079cbaf38af752402c29e1a888a9f044403baf784693de3147c7c29097a4157",
+            "headers": "08ar87ji8p8a97cq43bg1bv00330vd41vm23c4i4c8jkskzk3ifs",
+            "x86_64-linux": "dce41d6d9a36a2854c5fa1a97f90bc7a8ac8285cf2a76fe3f997c7a02432b364"
         },
-        "version": "43.7.2"
+        "version": "43.7.5"
     },
     "44": {
         "hashes": {
