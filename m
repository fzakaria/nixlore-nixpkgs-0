From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/43] electron-chromedriver_42: 42.11.4 -> 42.11.5
Date: Mon, 14 Sep 2026 14:35:26 +0000
Message-ID: <563238.patch.bb5a0e0cc7d4@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/bb5a0e0cc7d4b89eaea88a15fd14c23809da28b7
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.4...v42.11.5
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 7629d8c0268b..9b7557cbc79c 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "141efd6d25b61f31f59704077d8e6f646132d9ac7d4fae39a06e9824aa78029a",
-            "aarch64-linux": "e00d63e5812317df1c4eda7c97a3747be3ba7fc34816d3e8627693a5b152bbe0",
-            "armv7l-linux": "7021bbd48cdd2dffbdf161a670ad7f8da75e3cc62850cc88d47514c670461cd5",
+            "aarch64-darwin": "b0d947f4ba604ea800ec241ed087d1b3dcf1d5937c0877db00ed5ad972c15170",
+            "aarch64-linux": "f72816714fadd5b4d6b357ee009ffdd1d3a1d9378d55d02dcfa315a4f633114f",
+            "armv7l-linux": "ab5209d3f967e2c4d8ea12c413d7c31c9ca53ad5b53a06d4007b9fdfb4b09905",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "0a871813f1a3f8c60786f8cb63b876863f3e6bae497216eee098e12315e4613b"
+            "x86_64-linux": "fcd68e54dcc627117342d3125c2aaa37a37b719a5e8a06bfa9cd4fe4a6b6f87f"
         },
-        "version": "42.11.4"
+        "version": "42.11.5"
     },
     "43": {
         "hashes": {
