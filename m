From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] electron-chromedriver_42: 42.5.1 -> 42.7.0
Date: Thu, 23 Jul 2026 12:50:54 +0000
Message-ID: <544849.patch.4398dd27900f@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/4398dd27900f2ab0edbff6c21fd46ad08c9650b6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.5.1...v42.7.0
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 91d6c9af58f7..d2483cdf45b5 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "6bc1ce38660096ac4e669e0acf79abd9de22d180fd9f018babaa5da76668a80f",
-            "aarch64-linux": "859700b9cb1e98f70208baa92e431eb1d102bd27621a5a695aa7a75327e072e6",
-            "armv7l-linux": "308bd2664d9797512e93f9b2ed17bf62fae9e12cd12ff6812b4493d388cd0904",
-            "headers": "1ibm3ds3k2ih6bpmynics2dzhi437l73l8b3bmhx7gh4ghflaln0",
-            "x86_64-linux": "e0db56b8781035a48aae7fefdac311abb8993a7f6e72009e7adfb70926565bf0"
+            "aarch64-darwin": "132a4b6b33cfa5c9dfaaca8405c15f6d68b7c0b32de7df290be13ea774b65635",
+            "aarch64-linux": "60d1feb1bb9cb678d125e98eebf548dc8c7c4bd34f8d63dc910264601d647cb4",
+            "armv7l-linux": "76371d4a8a35552c68a46030540fe7eac712a5699b02591bb2cd9088ac41bf66",
+            "headers": "05ay892md7p872aii3kykl97nl082wmnnlb3hm2mwxpwwi0amzf1",
+            "x86_64-linux": "956dcc0304b21530167cc52bc8fafddcc9671fc832b5c7be29f8f2b5d1c434a9"
         },
-        "version": "42.5.1"
+        "version": "42.7.0"
     },
     "43": {
         "hashes": {
