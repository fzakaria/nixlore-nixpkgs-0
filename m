From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] electron_42-bin: 42.11.3 -> 42.11.4
Date: Mon, 14 Sep 2026 14:35:16 +0000
Message-ID: <563238.patch.50fdfd31cf19@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/50fdfd31cf19007df3ecd28a6f48fd30215792b7
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.3...v42.11.4
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index aa0dc8ec64c3..4fa705de706b 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "829a921e166f92c3486a56b2bc3b4b09e3fb9a28dee331f4d5766258528343ec",
-            "aarch64-linux": "b07e75414c8c24559451c1c901e16da9de8ae842d08cf472fd5f0ebc12e99344",
-            "armv7l-linux": "5923b738636711fde602ee0e5830cce9a22be9d16bc93f882720a3dedb088460",
-            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
-            "x86_64-linux": "eea46e83e275fe38be7bd8068ea65750954d3c52330dd98719c09ddd4f60735f"
+            "aarch64-darwin": "0fd10758eefb6ce2eb7246c99c664cc9185ed29e52736e5cd9f7270b281e6eec",
+            "aarch64-linux": "4e6778a47fd7837d6e717fc1128c2871f8019df5a6663c1a27ba9975847f793e",
+            "armv7l-linux": "4d0421d19053bdd528207da605755532a04c50cd479d0aa6d83d62c292e63cd6",
+            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
+            "x86_64-linux": "7b42aca599bd6ed898775f9f9e7afcc00483a8a683c9e5a6cbaaab1abcf2e8b1"
         },
-        "version": "42.11.3"
+        "version": "42.11.4"
     },
     "43": {
         "hashes": {
