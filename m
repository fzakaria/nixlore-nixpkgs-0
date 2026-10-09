From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] electron_42-bin: 42.11.3 -> 42.11.12
Date: Fri, 09 Oct 2026 08:28:13 +0000
Message-ID: <572052.patch.4daaacec6991@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/4daaacec6991b3ffc173132edccffe6ecc358a07
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.12
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.3...v42.11.12
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 61683072abc8..7e1762358a80 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -45,14 +45,14 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "829a921e166f92c3486a56b2bc3b4b09e3fb9a28dee331f4d5766258528343ec",
-            "aarch64-linux": "b07e75414c8c24559451c1c901e16da9de8ae842d08cf472fd5f0ebc12e99344",
-            "armv7l-linux": "5923b738636711fde602ee0e5830cce9a22be9d16bc93f882720a3dedb088460",
-            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
-            "x86_64-darwin": "f4809dc727aff78711dd3df6ea31429ff58c101408c0aa4a4d4adbbd3b75334d",
-            "x86_64-linux": "eea46e83e275fe38be7bd8068ea65750954d3c52330dd98719c09ddd4f60735f"
+            "aarch64-darwin": "ef1b36456da7e5d0460bf7524ea76424373002d54120449c889d1dde9d7fccbc",
+            "aarch64-linux": "a44ff616c46e117a8af7c4a179d92d29462d5434f67d8a4345438bc9ced5924b",
+            "armv7l-linux": "7cb287440aedd430ecaa5d9b8cc88b910b39ed97ba49371b81256b2fa011718a",
+            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
+            "x86_64-darwin": "e0081f6f9aa106d9e2da5d66d2c8af281c85ee48ca853cb9b8c834ea7bb4c9e8",
+            "x86_64-linux": "1f17c115389c6395ce4b19b29ee2ec4be2208257514d61e269f1c0a7323bd45d"
         },
-        "version": "42.11.3"
+        "version": "42.11.12"
     },
     "43": {
         "hashes": {
