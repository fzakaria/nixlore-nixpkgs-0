From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] electron-chromedriver_43: 43.8.0 -> 43.8.1
Date: Mon, 19 Oct 2026 14:40:33 +0000
Message-ID: <576022.patch.94c032e78220@nixpkgs.nixlore.dev>
In-Reply-To: <576022@nixpkgs.nixlore.dev>
References: <576022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576022/commits/94c032e782204a335a576f843104a0f2e4f9feef
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.0...v43.8.1
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 3ff3eb9d32f6..51df527e7825 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "8ad54176be237f6d8e3575fa61eff2a7907d458f8dba44cf99d59f0aa971ba08",
-            "aarch64-linux": "b914d1e63fd6f78450872a1fa3988c0790cd21d38a229c3a223ea3201380287a",
-            "armv7l-linux": "262e259778eb5f85aa08a06eeda6d7a1522a03711cf65047676dfa48c3a0b868",
-            "headers": "1xnkpjsnfsz83z1wplypwaf66wc3r74zbxq32sdpzzp2616gac41",
-            "x86_64-linux": "99b4aad789ef37ba327cb866bf7d058bbb4d1d6a30b8f448c8ebdc49330a5b5d"
+            "aarch64-darwin": "dea2daea9e514a0680698d5288d7daac0e4764b2c65c87ea6a9722aedb9732b7",
+            "aarch64-linux": "c8cdc3586c831bc8f5aeefae3090038081612d4e70fd726f4af8c56d850cf3c8",
+            "armv7l-linux": "85a5fe769f08264a83d07165b169752b20194028a73706da78988713b563b0d7",
+            "headers": "1ccbjqf42rlicz3r706mwrkpjcrzcsdzn1xyd81n80fg7khsah4f",
+            "x86_64-linux": "db0e18ecf429a7098ef294031062b8449889811f52cf6fcfc1aed87c41ac7326"
         },
-        "version": "43.8.0"
+        "version": "43.8.1"
     },
     "44": {
         "hashes": {
