From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] electron-chromedriver_44: 44.3.0 -> 44.7.0
Date: Fri, 09 Oct 2026 08:28:18 +0000
Message-ID: <572052.patch.8460f2c3cf3d@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/8460f2c3cf3de50013b8f7d5bfa753fee74edd29
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.3.0...v44.7.0
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 11a46642648f..514c91833e20 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -67,12 +67,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "4ddb6a5f9c5f5c2bd3897aa36a63a161ef350e4f38bd118acfa924ad6e98f75f",
-            "aarch64-linux": "cecf416116f2273461e10b0f14eaa2318e6b66e44b6bbe7439866ce1bf6bc4e7",
-            "headers": "0pns4rylzr1a330cjmmcgyvdh19glhrgp2723gpi08xq027anrh8",
-            "x86_64-darwin": "b549a5916a630f879b6837a6d52947d679598b5b90b2317013f7cb1dc6f3cf8a",
-            "x86_64-linux": "53167b1bdf4c7887b29b228c0b5f3f43704d9c8917859c42fe98da97cf03e444"
+            "aarch64-darwin": "d264af15039483fb60902d66b4af36d6b5baf19fae301aba697f187934dd0d6b",
+            "aarch64-linux": "a66b4bc8847abe26b2444c949f8d4e228b8fe685432df4af795d53841aa3d6c3",
+            "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
+            "x86_64-darwin": "6355cff2f75a1d6bc629d4c274fa14731999d8e38822f8f2f2089738a26735e6",
+            "x86_64-linux": "da91691d51888045c5cda59fd30ba2ddf4dd3761f4bc16149b89d30ec2cb4233"
         },
-        "version": "44.3.0"
+        "version": "44.7.0"
     }
 }
