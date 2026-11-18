From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] electron_44-bin: 44.10.2 -> 44.11.4
Date: Wed, 18 Nov 2026 14:21:49 +0000
Message-ID: <589934.patch.9f8896a7b14c@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/9f8896a7b14c519150a651f0b77b8c37f92f115e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.2...v44.11.4
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 9811712d51ea..d8ba1738a9c4 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -67,13 +67,13 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "1ef6142549160fe8572ca989212cb5fc3efd5fade445b5ac25639bfa9408a80d",
-            "aarch64-linux": "17c7e2740c397957255d2eda16f8f9042230f84ffb458400a9cc14f9e0dd6879",
-            "headers": "07nhjq46jq4xrgwcq9yl8xcijp2swp3vzml74ryhlz9kcvnjmm8v",
-            "x86_64-darwin": "846033297c88ec2f9f90cd88cf2d6fc12c52ba4a1797d230c20806dff21a21bb",
-            "x86_64-linux": "d2f9319dc81d6786c684a80f63d728421761f55a27a3ae3bd373250f0f40fdca"
+            "aarch64-darwin": "ddc6e4f7934fa784f1587b1fb0c91d099270b0188ee35c9480723482e810138f",
+            "aarch64-linux": "3a498b5741b995eb4a239582ee49bca743082cf1d13f6f9c26bca3ad8fa6d14a",
+            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
+            "x86_64-darwin": "a23563f73d582cf65e0b151e728d9b8716cee8f95d1b7a27ea6ac0f0d05d4439",
+            "x86_64-linux": "0b4cf0c40d985d7205a3734103ba708b57a6c6321e7f9e15ce3ce326c8c864e6"
         },
-        "version": "44.10.2"
+        "version": "44.11.4"
     },
     "45": {
         "hashes": {
