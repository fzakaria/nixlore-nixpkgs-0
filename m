From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] electron_44-bin: 44.11.3 -> 44.11.4
Date: Wed, 18 Nov 2026 14:44:39 +0000
Message-ID: <589942.patch.0b37f0694d9a@nixpkgs.nixlore.dev>
In-Reply-To: <589942@nixpkgs.nixlore.dev>
References: <589942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589942/commits/0b37f0694d9a425143afb9b493570331e6008bd4
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.3...v44.11.4
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 5b21f8a66fa8..7b0393b002e2 100644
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
