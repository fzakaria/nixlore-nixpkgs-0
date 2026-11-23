From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] electron-source.electron_44: 44.11.4 -> 44.11.5
Date: Mon, 23 Nov 2026 10:52:09 +0000
Message-ID: <592075.patch.5eb3ca3fda21@nixpkgs.nixlore.dev>
In-Reply-To: <592075@nixpkgs.nixlore.dev>
References: <592075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592075/commits/5eb3ca3fda21f71dad4ac569b253806ca037550c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.4...v44.11.5

(cherry picked from commit dd050ec04b08614afbc31ea384fd150d4a772e22)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index a8cb9e856824..5d1a3bca8e75 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-oSsESiSxaLZbuP9RTV43/RIz3xzxVydF4SmeYqs8Zvk=",
+                    "hash": "sha256-IJXQfTVX2MZKl53A+/2jUGPt6soJcXrBw2UCH0uYzCQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.11.4"
+                    "tag": "v44.11.5"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2854,7 +2854,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-Epqlt33VXrxFtZ2TppkXs0DMZUptqjPm4jH/LjUaJgs=",
+            "hash": "sha256-BA7g2U0m/e6j4Nkvp4tVhjLyTVsIRe8FWG0K1lmXgeg=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -2924,7 +2924,7 @@
         },
         "modules": "149",
         "node": "24.22.3",
-        "version": "44.11.4"
+        "version": "44.11.5"
     },
     "45": {
         "chrome": "156.0.8078.100",
