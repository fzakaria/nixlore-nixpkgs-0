From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] electron-chromedriver_37: 37.2.4 -> 37.2.5
Date: Sat, 09 Aug 2025 23:28:10 +0000
Message-ID: <432382.patch.b7ae06276037@nixpkgs.nixlore.dev>
In-Reply-To: <432382@nixpkgs.nixlore.dev>
References: <432382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432382/commits/b7ae062760371ad95a277fdf0278ef466ffe36c6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.4...v37.2.5

(cherry picked from commit 203920f3355e49a58ca0dd61d6940d77e64b89d9)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 1e9cb759bc7a..c0c12730a0e2 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,13 +45,13 @@
     },
     "37": {
         "hashes": {
-            "aarch64-darwin": "031cf7909e5a46d715382c23d2381b08ec6b56d8ed46bfb47e58d1e7acc26527",
-            "aarch64-linux": "bd66c67b9836ac1ed9d1b438ef520fd65b084b8497ce109ed84b0132cf19caf2",
-            "armv7l-linux": "43e3076bf1a88b0e8696d0b1b96b20ee5674771f5998b2b39c48222e687d8ae6",
-            "headers": "1rzvgfkaj2j9vb6x6x2405markb722vvvzkyb3p9mw8wlf8axliy",
-            "x86_64-darwin": "92bd0fc8f8385cffcc95246fc4d6cad99f4062a900b4a753732a7b8a1d458e2d",
-            "x86_64-linux": "c9475803b2d3b60a3b22dd4c9fccf083eb6aaf65c597733c3503e0ad5b93e85b"
+            "aarch64-darwin": "180636faf7b9eff3e40082da201d851a39c5d15c555c56b257e205f08a848902",
+            "aarch64-linux": "eb4185fefc1e67ed351f5e4e3937f648ab6a4fe7f8bfdce7897c4c678343050a",
+            "armv7l-linux": "835cd50630fb20bd693c829a5a0bba052b14819e980177a93d05de71c3c81182",
+            "headers": "10w8x8gn54ix85j7kw557s00rqpg7mdk7s60ys8nvkkx7k71z7gh",
+            "x86_64-darwin": "07d35252016fdada02113ea17161a975de2e8591b6024b68272b9bc0b08ce47e",
+            "x86_64-linux": "b24b57becdcf5965d6221bd9445f135f4e07133250315fb72aa2b06b0348e00b"
         },
-        "version": "37.2.4"
+        "version": "37.2.5"
     }
 }
