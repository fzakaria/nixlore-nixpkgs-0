From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] electron_44-bin: 44.10.1 -> 44.10.2
Date: Sun, 01 Nov 2026 20:43:58 +0000
Message-ID: <581928.patch.b2d0aba3299d@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/b2d0aba3299d689c62147c181479b36ebf56f071
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.1...v44.10.2
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 9c07c203e786..ad2b626e3607 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "687f922034f1e991ab34ed7f47c4cb4e5c5e85e974b0ce155c22ce6d6f699aa3",
-            "aarch64-linux": "0e16c008d628a9c8758ee75b6e2faf2f2ee5365e7e522f0884c8e52d0d551d2c",
-            "headers": "01giz7ha44qa3c52yx04rn31hr28lpiv20j14rl2jkjx64rzkhmf",
-            "x86_64-linux": "2be868b71b0aa71f30e6b5567a106a35a049385e963183c074aad1975ead5167"
+            "aarch64-darwin": "1ef6142549160fe8572ca989212cb5fc3efd5fade445b5ac25639bfa9408a80d",
+            "aarch64-linux": "17c7e2740c397957255d2eda16f8f9042230f84ffb458400a9cc14f9e0dd6879",
+            "headers": "07nhjq46jq4xrgwcq9yl8xcijp2swp3vzml74ryhlz9kcvnjmm8v",
+            "x86_64-linux": "d2f9319dc81d6786c684a80f63d728421761f55a27a3ae3bd373250f0f40fdca"
         },
-        "version": "44.10.1"
+        "version": "44.10.2"
     },
     "45": {
         "hashes": {
