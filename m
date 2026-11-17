From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wechat: 4.1.13.26 -> 4.1.13.29; 4.1.15.55-270135 -> 4.2.1.5-270597 (darwin)
Date: Tue, 17 Nov 2026 05:20:25 +0000
Message-ID: <589331.patch.ea0dc966d9fd@nixpkgs.nixlore.dev>
In-Reply-To: <589331@nixpkgs.nixlore.dev>
References: <589331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589331/commits/ea0dc966d9fd2b66e0bfaae34dd8cf97da81fa7c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/sources.json | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/we/wechat/sources.json b/pkgs/by-name/we/wechat/sources.json
index 629e806316f7..84e0287c0ec6 100644
--- a/pkgs/by-name/we/wechat/sources.json
+++ b/pkgs/by-name/we/wechat/sources.json
@@ -1,33 +1,33 @@
 {
   "aarch64-darwin": {
-    "version": "4.1.15.55-270135",
+    "version": "4.2.1.5-270597",
     "src": {
-      "url": "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_4.1.15.55_270135.dmg",
-      "hash": "sha256-zuo1XVyTQZZY93f90QEPmxnRT6ttxVKvnCCM3a1/JI8="
+      "url": "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_4.2.1.5_270597.dmg",
+      "hash": "sha256-phf3VF4YrUKa925GV8+O04Ak50Q5nwsVWtDdGMFFNOM="
     }
   },
   "x86_64-linux": {
-    "version": "4.1.13.26",
+    "version": "4.1.13.29",
     "src": {
-      "url": "https://web.archive.org/web/20261012092649id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb",
-      "hash": "sha256-oNuMru6NHmz+CqXOWHECcPjXSpD/SSD1Oj/CKqCVb+k="
+      "url": "https://web.archive.org/web/20261120133510id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb",
+      "hash": "sha256-1bIcbiEYaliywv1BcSpO+Q+UUnNZMaa4UA6FxbCROws="
     },
     "upstream": {
       "url": "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb",
-      "x-cos-hash-crc64ecma": "10867328176854818451",
-      "x-cos-version-id": "MTg0NDQ5NTIyNzg5NTUwNjk2Nzk"
+      "x-cos-hash-crc64ecma": "8066812753964569782",
+      "x-cos-version-id": "MTg0NDQ5NDg5MTYwNzA1NzI0MTU"
     }
   },
   "aarch64-linux": {
-    "version": "4.1.13.26",
+    "version": "4.1.13.29",
     "src": {
-      "url": "https://web.archive.org/web/20261012095035id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.deb",
-      "hash": "sha256-N0cy7aiKbzp+TrMV5k5frHPvF5I9UE0kKWTxntG4DHU="
+      "url": "https://web.archive.org/web/20261120134547id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.deb",
+      "hash": "sha256-ue4SukF/9ohA1XAg73AUq7I8e09MAM6AdnKxAMkLyFM="
     },
     "upstream": {
       "url": "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.deb",
-      "x-cos-hash-crc64ecma": "14009050578420750826",
-      "x-cos-version-id": "MTg0NDQ5NTIyNzg5MzMyNjI0NTY"
+      "x-cos-hash-crc64ecma": "7451215288536858860",
+      "x-cos-version-id": "MTg0NDQ5NDg5MTYwOTA2NzcwMTE"
     }
   }
 }
