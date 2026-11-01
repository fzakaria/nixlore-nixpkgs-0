From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] electron_43-bin: 43.8.6 -> 43.8.7
Date: Sun, 01 Nov 2026 20:43:56 +0000
Message-ID: <581928.patch.4d8b7c123135@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/4d8b7c1231355647e0c5623de812a7208634df54
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.7
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.6...v43.8.7
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 4f8310f2ac8b..9c07c203e786 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "dd3ef1cf749e11f4426a1b5fb203bff1dbbc8cd589f43c46423ee40a87371390",
-            "aarch64-linux": "4db7899786a668f6c85a480e8c2b96b53bf83b373c2e02b2c4ae9e506e55e05a",
-            "armv7l-linux": "bd43178771ed730ddd89341df3cd26baa5f58064ba5795b4f37e86d7ea7bfc10",
+            "aarch64-darwin": "e09665902c46a648800b998e4271052a7819bd48ad02dc22d8c1452d248bfa09",
+            "aarch64-linux": "896adbfc3e6002ba64e93a80ed59ac0fa7b266a483537ae4fb1cc328c852b61a",
+            "armv7l-linux": "1227cedde8835d6949eb2a460c555a445c92f71cf176e278b83877b5b81d4f24",
             "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
-            "x86_64-linux": "1c657678e0701c5d55b18a3fe18cd9e8a0a375c976292fbfb8406ab13a763402"
+            "x86_64-linux": "2f8e1a625c4f84bd7a6cbf1c0cb8d37a6ddb45050aab89be1adcbc818a5c1689"
         },
-        "version": "43.8.6"
+        "version": "43.8.7"
     },
     "44": {
         "hashes": {
