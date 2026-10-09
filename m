From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] electron-source.electron_43: 43.7.7 -> 43.7.9
Date: Fri, 09 Oct 2026 08:28:26 +0000
Message-ID: <572052.patch.6cdd6a28d56c@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/6cdd6a28d56c238f001ec999b97fa9ad83255fb8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.7...v43.7.9

(cherry picked from commit 3dcd549f0455b5418634c8729945b58466ac8a75)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 1e0e04a72b15..802218b90927 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1504,10 +1504,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-miOYOZYPTE1iB7aPPBiE3TvvhDBCPAp8wteSVS+EuF4=",
+                    "hash": "sha256-+73dtsqtav1M6LouBnUMceyonB+MFMR1EzXjsmABoKo=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.7.7"
+                    "tag": "v43.7.9"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2823,7 +2823,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-HiwgiBW34bvgpajmz1qCrPQVd1mO5vkNVzaimloWe5Q=",
+            "hash": "sha256-8r0r7WXrM4HlS2qKMHbyxS+4zet646JKjTEtSyCTqqs=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -2893,7 +2893,7 @@
         },
         "modules": "148",
         "node": "24.21.0",
-        "version": "43.7.7"
+        "version": "43.7.9"
     },
     "44": {
         "chrome": "152.0.7977.130",
