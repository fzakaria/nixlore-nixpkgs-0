From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/43] electron-chromedriver_42: 42.11.3 -> 42.11.4
Date: Mon, 14 Sep 2026 14:35:17 +0000
Message-ID: <563238.patch.f56ed7060a6c@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/f56ed7060a6c7a733742c9b45426955e4f19c8fa
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.3...v42.11.4
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index d1cab9928898..adee18f70078 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "ccb254d7be31327137ba0ca7550b4ab3881fc5392e91fcc70fe30887dda7dc87",
-            "aarch64-linux": "c490ddc2f45125dd610707c5cdcfec107d5da872fce72954179948e4afc74842",
-            "armv7l-linux": "634afe67b72ca4a853c9848861a07d9896bf9c6a02c354e35cbf72c6f3df07e2",
-            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
-            "x86_64-linux": "655911685cdcaf74210ded16dd1dc3785555b6160a5916a929fb9a843e36ee82"
+            "aarch64-darwin": "141efd6d25b61f31f59704077d8e6f646132d9ac7d4fae39a06e9824aa78029a",
+            "aarch64-linux": "e00d63e5812317df1c4eda7c97a3747be3ba7fc34816d3e8627693a5b152bbe0",
+            "armv7l-linux": "7021bbd48cdd2dffbdf161a670ad7f8da75e3cc62850cc88d47514c670461cd5",
+            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
+            "x86_64-linux": "0a871813f1a3f8c60786f8cb63b876863f3e6bae497216eee098e12315e4613b"
         },
-        "version": "42.11.3"
+        "version": "42.11.4"
     },
     "43": {
         "hashes": {
