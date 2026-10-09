From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] electron-chromedriver_43: 43.7.7 -> 43.7.9
Date: Fri, 09 Oct 2026 08:37:36 +0000
Message-ID: <572057.patch.d38000d3ed8b@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/d38000d3ed8bdd2010bb64117715c57f2b15824f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.7...v43.7.9
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index da79f1215b00..90ce4901b4cb 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "b9b7d9ff132e9655a574f03edfb01add8d43a8b0d3a79320c226f6aa99c922ea",
-            "aarch64-linux": "091707f83e4191f36848152d664c80c255572dfe36a042250ca94037c06959d2",
-            "armv7l-linux": "9c3dc509c12709522a22e3c4eb3270907050391fe05d89f68ab5ea689f9aa5b2",
+            "aarch64-darwin": "c05c641d1b675a5790d258ba01fbc29f80701955bba7c0f5e076c242c646ea22",
+            "aarch64-linux": "5c9de46e88fb6e25751771d26575b47ed98ca2abca93f5a17ee49a58de45bb63",
+            "armv7l-linux": "f2629a03f06df09a0aa95721ad6565c3ed511df620e7ea9ac35419410785f776",
             "headers": "08ar87ji8p8a97cq43bg1bv00330vd41vm23c4i4c8jkskzk3ifs",
-            "x86_64-linux": "7ea6157ec70b065ef6a7f77fc1822dc6441f5702b0f99660e26cfca1897ecfa4"
+            "x86_64-linux": "d8fec0883c0f66fd105326788411becc63cc3fd10311c0041ebe8e963e0a3e66"
         },
-        "version": "43.7.7"
+        "version": "43.7.9"
     },
     "44": {
         "hashes": {
