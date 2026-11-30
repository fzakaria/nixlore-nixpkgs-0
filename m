From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: 26.3-256 -> 26.4-58
Date: Mon, 30 Nov 2026 12:44:42 +0000
Message-ID: <595546.patch.5ddfb85396ad@nixpkgs.nixlore.dev>
In-Reply-To: <595546@nixpkgs.nixlore.dev>
References: <595546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595546/commits/5ddfb85396ad1ae44de744e82b8c944d7ad35b6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papermc/versions.json | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/papermc/versions.json b/pkgs/by-name/pa/papermc/versions.json
index 21a2f4f9ee70..8fd222c019ae 100644
--- a/pkgs/by-name/pa/papermc/versions.json
+++ b/pkgs/by-name/pa/papermc/versions.json
@@ -1,8 +1,14 @@
 {
+    "26.4": {
+        "hash": "sha256-OV3VdSpfMn9jrYWB/ha6cUU5U0KiJtzKpMGmyCBqqyY=",
+        "version": "26.4-58",
+        "url": "https://fill-data.papermc.io/v1/objects/395dd5752a5f327f63ad8581fe16ba7145395342a226dccaa4c1a6c8206aab26/paper-26.4-58.jar",
+        "javaVersion": 25
+    },
     "26.3": {
-        "hash": "sha256-yGuvg7H7DrDVcvOUhMJCIQiWxq35zJNC1cFsTecMm9w=",
-        "version": "26.3-256",
-        "url": "https://fill-data.papermc.io/v1/objects/c86baf83b1fb0eb0d572f39484c242210896c6adf9cc9342d5c16c4de70c9bdc/paper-26.3-256.jar",
+        "hash": "sha256-Innk4HEgZ5yIR+7iRWWzdJS4GJt/2fM3Z6N1fy8EE2Q=",
+        "version": "26.3-273",
+        "url": "https://fill-data.papermc.io/v1/objects/2279e4e07120679c8847eee24565b37494b8189b7fd9f33767a3757f2f041364/paper-26.3-273.jar",
         "javaVersion": 25
     },
     "26.2": {
