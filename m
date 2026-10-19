From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] electron-chromedriver_42: 42.11.14 -> 42.11.15
Date: Mon, 19 Oct 2026 14:40:25 +0000
Message-ID: <576022.patch.69fcdb54f1ec@nixpkgs.nixlore.dev>
In-Reply-To: <576022@nixpkgs.nixlore.dev>
References: <576022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576022/commits/69fcdb54f1ecef61fdf80e4203880b5b14710a99
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.15
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.14...v42.11.15
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index edaf50e65691..3f1e60ddd052 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "df600a318802e81d7072f83406d73f2962d16f1d9731f55f44c070c30c18cd18",
-            "aarch64-linux": "e4eb2787cc32649808173daa521bf4acc2ee3cf5d8fc55ad3f8c7f88833b0db3",
-            "armv7l-linux": "31ea3acd1c7074b208c624f3cf2dade480e371140747c595631216331306a046",
-            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "7098681887e4641a8f04011a36c4d8e7e11792f42f3bc66979feb7e657c341e5"
+            "aarch64-darwin": "c43debd41add59ad09c2e49544bef63d6bf1f505f0d8e9cddce1010d80f60efc",
+            "aarch64-linux": "d9574acfeb67db20b4694212491ca664fd2cc57bf46d60e39e29ecd39162bbed",
+            "armv7l-linux": "4f273e45c3a17fd05436a02f64b8fea28bf799b72b8847cff113d8b68a6979ca",
+            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
+            "x86_64-linux": "586749a56b9863c1905101845bef859d3d186d61810ebe428091dfcd4f209160"
         },
-        "version": "42.11.14"
+        "version": "42.11.15"
     },
     "43": {
         "hashes": {
