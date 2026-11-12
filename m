From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] electron-chromedriver_45: 45.3.1 -> 45.3.2
Date: Thu, 12 Nov 2026 11:36:49 +0000
Message-ID: <587148.patch.0f6b0f8e07db@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/0f6b0f8e07db075f6fb7942d888a58d5cba3e3de
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.1...v45.3.2
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 581d409d8138..2bd01de60675 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "0a777f58097e0cb2ea977adff6fb739f5f3658718f09be40d3984fcbc70f63c0",
-            "aarch64-linux": "b4afff12b5612c2ec3ab46f9ccae23dfd24b341a508f74c2e7246bebbbb58da5",
-            "headers": "0lz8y3qf9yc7b0wrx2lg3mvldm7a0nsmra2x2qwk3qp1453wn37g",
-            "x86_64-linux": "73c8ee2e7dd27df15202a50b4e66579fdb47d3a8ad3509f2d79f27f0e205f682"
+            "aarch64-darwin": "2f0f07b848442993ba253c4b5b93f71dc10b3e90e6ff96d658c360326af7e8c9",
+            "aarch64-linux": "8a44b6229fb9e7237acf27bab6e0e829e7eba693cd643bb7de52e0c253e1d539",
+            "headers": "033ky9v4nws1w2c9icyxabvpaf86h5gig3vzcxhr87bbmsagv1wl",
+            "x86_64-linux": "6de1692e76f04b69cb1f18b2cb17afb7fc9b3a374c3772727d48a591d55c0ce6"
         },
-        "version": "45.3.1"
+        "version": "45.3.2"
     }
 }
