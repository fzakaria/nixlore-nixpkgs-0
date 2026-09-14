From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] electron-chromedriver_43: 43.7.1 -> 43.7.2
Date: Mon, 14 Sep 2026 14:35:28 +0000
Message-ID: <563238.patch.1fb48270a6e7@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/1fb48270a6e7f2b06b744e280c7ea3a815d2948b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.1...v43.7.2
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 9b7557cbc79c..793323058d77 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "f96fccede619e55456ff7b4201242e9372758021603aa3f7450eeb669d6c31bd",
-            "aarch64-linux": "603427a17f06018d0d8540635fd9d408a3af704a69422ee8f6907c578ca43e78",
-            "armv7l-linux": "f01958f78c3303e65cc50e0d502b9607afac179c3c701e5e5a106faa5cfd6234",
-            "headers": "1yyscjw8pmn4lj9i9hzd3ygvmcmj9mbigkh502xgf9b93y772gf4",
-            "x86_64-linux": "7c9ca4664605f10ac0f649a83f34720c636b3675a143db6d82a31c1f6a660c70"
+            "aarch64-darwin": "ebf64a5fe001418e421af3816f4406f051b8b349bdaddddc5ed6b37319d4ad36",
+            "aarch64-linux": "8f343bff718b9d0611d55a82af81322cabe89211045ce82cd798aa8e74ba024c",
+            "armv7l-linux": "ab704f36708300dc1455a250af8717ca18abb2c8216856dc6ff3610e8f641183",
+            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
+            "x86_64-linux": "72fe64269df183c8b7438e77e5fc1d983dfc8fc4b591d2ca2bfb84ddbbae896d"
         },
-        "version": "43.7.1"
+        "version": "43.7.2"
     },
     "44": {
         "hashes": {
