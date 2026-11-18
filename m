From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] electron_44-bin: 44.11.3 -> 44.11.4
Date: Wed, 18 Nov 2026 09:36:11 +0000
Message-ID: <589849.patch.30dc0f62a8d2@nixpkgs.nixlore.dev>
In-Reply-To: <589849@nixpkgs.nixlore.dev>
References: <589849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589849/commits/30dc0f62a8d274925687515a0b4b3c1e8fdf69d6
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.3...v44.11.4
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 6bc136de8784..92cde3af4929 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "2580071374dcd1691474d4402a9e145ae48d19418830abf9b91e6394ea7ad093",
-            "aarch64-linux": "871c8056a78cb8d3fe6b09842cdda54552623818264eea47c82e93c18e4961e4",
-            "headers": "150js08hvdrix30ya7my8wv0vi5zr71vf96h2kzfy9dbwk58f29i",
-            "x86_64-linux": "f2390c1e7803e5f4d59d46a92fd7067d0b13c237d0dec886b00e63d0078078d4"
+            "aarch64-darwin": "ddc6e4f7934fa784f1587b1fb0c91d099270b0188ee35c9480723482e810138f",
+            "aarch64-linux": "3a498b5741b995eb4a239582ee49bca743082cf1d13f6f9c26bca3ad8fa6d14a",
+            "headers": "1p19zjz2akqj8wk8jwz3vh7ll0rszvlx1n2srjznxyfkqjybm9c1",
+            "x86_64-linux": "0b4cf0c40d985d7205a3734103ba708b57a6c6321e7f9e15ce3ce326c8c864e6"
         },
-        "version": "44.11.3"
+        "version": "44.11.4"
     },
     "45": {
         "hashes": {
