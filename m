From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] electron_37-bin: 37.2.4 -> 37.2.5
Date: Sat, 09 Aug 2025 23:28:09 +0000
Message-ID: <432382.patch.f9f555c950ff@nixpkgs.nixlore.dev>
In-Reply-To: <432382@nixpkgs.nixlore.dev>
References: <432382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432382/commits/f9f555c950ff7edd9e96d9aa5e028fa5c04f56bd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.4...v37.2.5

(cherry picked from commit 623ef43439ac425d0763906d19986e3a714134ac)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 6b255f7c39f6..4501dbd7c0e7 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -45,13 +45,13 @@
     },
     "37": {
         "hashes": {
-            "aarch64-darwin": "9afb0df95873270ab62865302cdae252dcdb1c4d785735c17361885c5ca3189f",
-            "aarch64-linux": "02f6949eed7785a1c11a5f262ad134e670d1f1843094368c47bef63fbca155f0",
-            "armv7l-linux": "1ba4946795e04d977be565a45eea990fc6c7ff4cfedd36291a43ff2185dba919",
-            "headers": "1rzvgfkaj2j9vb6x6x2405markb722vvvzkyb3p9mw8wlf8axliy",
-            "x86_64-darwin": "d0382b5f309ca5693c84d0870dd856b0113d504c17cbf0a2cf5718749d1e8873",
-            "x86_64-linux": "027d6ebaf5eef805d1f9158feab3fdc10912c7a420a0fe7dcd1c18f4f2b601db"
+            "aarch64-darwin": "bae1c77923a3bc7c6065535ca04e6679b7a92256182f84755216c9c495cd7ced",
+            "aarch64-linux": "d0651db80a6f7eb047b4eaed3d9b836a48f059c144fc3d86f33a5031033fe6bb",
+            "armv7l-linux": "ea8b8ec3bf23c7185ec86f0caecd5c3037bd5a4c29ed64dc361eaaad6f456c4f",
+            "headers": "10w8x8gn54ix85j7kw557s00rqpg7mdk7s60ys8nvkkx7k71z7gh",
+            "x86_64-darwin": "6652196a5e5475a51f72d892f450973a5c1742c75491979249f412e9e0cb2f1c",
+            "x86_64-linux": "8fbb9e05130bde60db97a05c07969039a83e7adb9885251f90727ad1e0684be7"
         },
-        "version": "37.2.4"
+        "version": "37.2.5"
     }
 }
