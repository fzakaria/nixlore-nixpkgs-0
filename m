From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-chromedriver_43: 43.8.12 -> 43.8.13
Date: Fri, 27 Nov 2026 09:30:31 +0000
Message-ID: <594040.patch.20793c136707@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/20793c13670726b1923f706400afab8df4277762
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.13
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.12...v43.8.13
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 05877c1102f9..913b6ebec1bc 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "a9817b6b1bce10815f9992a8aefffcf078bc8697961cd242d64043e15d632f0a",
-            "aarch64-linux": "0a4ef4c5db8dce629087c28e0746fecd3cc6502ef837590bd6be45c217ef32a6",
-            "armv7l-linux": "20fd6a053d758cd401eff3b36d51ff25aa956c1298e98d7e69d6e8e720adcfc4",
-            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
-            "x86_64-linux": "7a8fe807de110d18bbde8dbd16810eb34cd40d22e8535002b079c1abff4ed56f"
+            "aarch64-darwin": "29f86584d93206b954da60d132e90ea68c31c3822e6f0eba78d62486e11f3c25",
+            "aarch64-linux": "609acbcf7eefcffd7a58c81f7f632141ba640b860f8293bb3c9c304f967cb949",
+            "armv7l-linux": "29643dfb08fa4ef55be4b4fe0a7e47aa1ae2f1cb97587f585249d7debd85a3c4",
+            "headers": "05m7cs4vb7n0jz1syqb7a50fgs21y7p1gsxw2l6j5c75vzly44xq",
+            "x86_64-linux": "ec28de8f39cdad5125da42ce61ec1a15f4a20dbd9bef09dca9eb4c62ed038249"
         },
-        "version": "43.8.12"
+        "version": "43.8.13"
     },
     "44": {
         "hashes": {
