From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] electron_44-bin: 44.10.2 -> 44.11.2
Date: Thu, 12 Nov 2026 11:36:37 +0000
Message-ID: <587148.patch.95d5fd355660@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/95d5fd35566033b5a221c532a0a482ddb925e7b6
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.2...v44.11.2
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 445ea27f9713..6c236cb850a7 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "1ef6142549160fe8572ca989212cb5fc3efd5fade445b5ac25639bfa9408a80d",
-            "aarch64-linux": "17c7e2740c397957255d2eda16f8f9042230f84ffb458400a9cc14f9e0dd6879",
-            "headers": "07nhjq46jq4xrgwcq9yl8xcijp2swp3vzml74ryhlz9kcvnjmm8v",
-            "x86_64-linux": "d2f9319dc81d6786c684a80f63d728421761f55a27a3ae3bd373250f0f40fdca"
+            "aarch64-darwin": "100fae9cc9112273b8880eb18c324c8016437f967b1c358404a2fea1f2e9836d",
+            "aarch64-linux": "76b782cd24ef3de97347c030e3c5905ce4bbe8fefacdbd72df4a1652dda5f8bb",
+            "headers": "168mighy1izc083l1gbn7piymqa8y051v9i0hi24ks9fm489yiwq",
+            "x86_64-linux": "910cf4abd910e065c9b3685e9c00d61f9fef1a74bab440bde3fa0de86331f103"
         },
-        "version": "44.10.2"
+        "version": "44.11.2"
     },
     "45": {
         "hashes": {
