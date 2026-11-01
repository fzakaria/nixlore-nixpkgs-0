From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] electron_43-bin: 43.8.3 -> 43.8.6
Date: Sun, 01 Nov 2026 20:43:49 +0000
Message-ID: <581928.patch.c384aebcad5d@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/c384aebcad5d489bd8e22895605400adff661cdd
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.3...v43.8.6
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 175f45209a93..179d96867647 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "08e693ae36cfd230105aabe70c626b1a243c13534a529c35a80c1b87cb8da7b4",
-            "aarch64-linux": "b814ab22abf0bce90fd2fffc1490efc94f388353bcdb2f744950744998fd97b1",
-            "armv7l-linux": "ce65b4ba52dabe1cf8e98933d057cb656b9b9c745ac0e1c859d331bc7a5da1ae",
-            "headers": "1k3idywwl7fxqjxx7i8r5la1h6v4fvmxs4lvfwipxx59vjnmncki",
-            "x86_64-linux": "73d7d6fe120c998db75834c23c8ce7ce8390607c198b2e167a28acd7937bef22"
+            "aarch64-darwin": "dd3ef1cf749e11f4426a1b5fb203bff1dbbc8cd589f43c46423ee40a87371390",
+            "aarch64-linux": "4db7899786a668f6c85a480e8c2b96b53bf83b373c2e02b2c4ae9e506e55e05a",
+            "armv7l-linux": "bd43178771ed730ddd89341df3cd26baa5f58064ba5795b4f37e86d7ea7bfc10",
+            "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
+            "x86_64-linux": "1c657678e0701c5d55b18a3fe18cd9e8a0a375c976292fbfb8406ab13a763402"
         },
-        "version": "43.8.3"
+        "version": "43.8.6"
     },
     "44": {
         "hashes": {
