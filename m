From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] electron_42-bin: 42.11.12 -> 42.11.14
Date: Fri, 09 Oct 2026 08:28:19 +0000
Message-ID: <572052.patch.2933fc85ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/2933fc85ffd4b17f06d999a3936928f3f723ccc8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.14
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.12...v42.11.14
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 78b66a1b31e2..2865c19f098d 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -45,14 +45,14 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "ef1b36456da7e5d0460bf7524ea76424373002d54120449c889d1dde9d7fccbc",
-            "aarch64-linux": "a44ff616c46e117a8af7c4a179d92d29462d5434f67d8a4345438bc9ced5924b",
-            "armv7l-linux": "7cb287440aedd430ecaa5d9b8cc88b910b39ed97ba49371b81256b2fa011718a",
+            "aarch64-darwin": "15856346793e4e7f3f2200a898473379b51eda1a7aea55c6b1a326d58750bad4",
+            "aarch64-linux": "94988ccf40f739495ceb010b73b69018aeac79ba24c14fd0cd40a5ba27ff8221",
+            "armv7l-linux": "c984aefaa4ca5b07051dd45321b03fa35b5ee530e5655143f00820894b323e10",
             "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-darwin": "e0081f6f9aa106d9e2da5d66d2c8af281c85ee48ca853cb9b8c834ea7bb4c9e8",
-            "x86_64-linux": "1f17c115389c6395ce4b19b29ee2ec4be2208257514d61e269f1c0a7323bd45d"
+            "x86_64-darwin": "3c509d3c2f59cfe235b81e26c3a490cb5ed07c49b88af110a84cfed5663db629",
+            "x86_64-linux": "0c8d31b8c2f2d30ffbb78cd4837e145e158971285777d67588ee2c166ecd7ed1"
         },
-        "version": "42.11.12"
+        "version": "42.11.14"
     },
     "43": {
         "hashes": {
