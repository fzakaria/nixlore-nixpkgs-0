From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/43] electron-chromedriver_43: 43.7.2 -> 43.7.5
Date: Mon, 14 Sep 2026 14:35:37 +0000
Message-ID: <563238.patch.0e17e7c73871@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/0e17e7c73871fa81cab84e4f4b2a59dadb4b9d50
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.2...v43.7.5
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index c0d07318f619..531862942889 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "ebf64a5fe001418e421af3816f4406f051b8b349bdaddddc5ed6b37319d4ad36",
-            "aarch64-linux": "8f343bff718b9d0611d55a82af81322cabe89211045ce82cd798aa8e74ba024c",
-            "armv7l-linux": "ab704f36708300dc1455a250af8717ca18abb2c8216856dc6ff3610e8f641183",
-            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
-            "x86_64-linux": "72fe64269df183c8b7438e77e5fc1d983dfc8fc4b591d2ca2bfb84ddbbae896d"
+            "aarch64-darwin": "7ca9d9e9654f66e63d3117b868f5407605af53ca6115bcf9f0490a68568afc14",
+            "aarch64-linux": "f85f88fe6cf1be1e55312c1302d1f3d7d0f319dfe4e7e610f9fbf3f0b682018f",
+            "armv7l-linux": "97f4939ba6d58954673cbda3c14ff5c0b00e5a4b7e70a1b166d0313da91a8a5f",
+            "headers": "08ar87ji8p8a97cq43bg1bv00330vd41vm23c4i4c8jkskzk3ifs",
+            "x86_64-linux": "854d5396d3abfb91284a9e66e6cb962a7e274aad28cd86ff6d5c22492bfc06d7"
         },
-        "version": "43.7.2"
+        "version": "43.7.5"
     },
     "44": {
         "hashes": {
