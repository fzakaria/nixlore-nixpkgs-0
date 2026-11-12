From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] electron_44-bin: 44.11.2 -> 44.11.3
Date: Thu, 12 Nov 2026 11:36:46 +0000
Message-ID: <587148.patch.453930852c75@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/453930852c75a534b3454bf7c375095704c4fe8d
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.2...v44.11.3
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 5fc5393582d0..153f4deeb6cc 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "100fae9cc9112273b8880eb18c324c8016437f967b1c358404a2fea1f2e9836d",
-            "aarch64-linux": "76b782cd24ef3de97347c030e3c5905ce4bbe8fefacdbd72df4a1652dda5f8bb",
-            "headers": "168mighy1izc083l1gbn7piymqa8y051v9i0hi24ks9fm489yiwq",
-            "x86_64-linux": "910cf4abd910e065c9b3685e9c00d61f9fef1a74bab440bde3fa0de86331f103"
+            "aarch64-darwin": "2580071374dcd1691474d4402a9e145ae48d19418830abf9b91e6394ea7ad093",
+            "aarch64-linux": "871c8056a78cb8d3fe6b09842cdda54552623818264eea47c82e93c18e4961e4",
+            "headers": "150js08hvdrix30ya7my8wv0vi5zr71vf96h2kzfy9dbwk58f29i",
+            "x86_64-linux": "f2390c1e7803e5f4d59d46a92fd7067d0b13c237d0dec886b00e63d0078078d4"
         },
-        "version": "44.11.2"
+        "version": "44.11.3"
     },
     "45": {
         "hashes": {
