From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] electron_42-bin: 42.11.12 -> 42.11.14
Date: Fri, 09 Oct 2026 08:37:45 +0000
Message-ID: <572057.patch.e08a90d6b066@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/e08a90d6b066e77c31ca9fe2e41c2d1b537ccc6a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.14
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.12...v42.11.14
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 2dd609d4e964..64900abacfc5 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -31,13 +31,13 @@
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
-            "x86_64-linux": "1f17c115389c6395ce4b19b29ee2ec4be2208257514d61e269f1c0a7323bd45d"
+            "x86_64-linux": "0c8d31b8c2f2d30ffbb78cd4837e145e158971285777d67588ee2c166ecd7ed1"
         },
-        "version": "42.11.12"
+        "version": "42.11.14"
     },
     "43": {
         "hashes": {
