From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] electron-chromedriver_43: 43.7.0 -> 43.7.1
Date: Mon, 14 Sep 2026 14:35:19 +0000
Message-ID: <563238.patch.68642281ae67@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/68642281ae67839b02521ff9bb9106122bee3fd2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.0...v43.7.1
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index adee18f70078..40ef0ab0d2d0 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "48e213476b6aef95f85f93772f4bbad1bfc333af463ffaed46e3fa94faf05af0",
-            "aarch64-linux": "f53e98ebfe1ccde4ee8be890cf7f5ab3c2ac898bcb58a2c68da200bdee7e14eb",
-            "armv7l-linux": "9ca6485046b669a54717e43c270c68d81728d6e9117e1475c12bb801f6803b11",
-            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
-            "x86_64-linux": "bd59b5650b974a77301ffdfd58ba53548f5d2f2f8092fc7c793282349f845e3e"
+            "aarch64-darwin": "f96fccede619e55456ff7b4201242e9372758021603aa3f7450eeb669d6c31bd",
+            "aarch64-linux": "603427a17f06018d0d8540635fd9d408a3af704a69422ee8f6907c578ca43e78",
+            "armv7l-linux": "f01958f78c3303e65cc50e0d502b9607afac179c3c701e5e5a106faa5cfd6234",
+            "headers": "1yyscjw8pmn4lj9i9hzd3ygvmcmj9mbigkh502xgf9b93y772gf4",
+            "x86_64-linux": "7c9ca4664605f10ac0f649a83f34720c636b3675a143db6d82a31c1f6a660c70"
         },
-        "version": "43.7.0"
+        "version": "43.7.1"
     },
     "44": {
         "hashes": {
