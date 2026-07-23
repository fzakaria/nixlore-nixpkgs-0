From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] electron_43-bin: 43.1.0 -> 43.1.1
Date: Thu, 23 Jul 2026 12:50:55 +0000
Message-ID: <544849.patch.fa7a5e6cc04f@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/fa7a5e6cc04f5a4640e1e5817cb46676f7fc9190
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.1.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.1.0...v43.1.1
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 76d896eb03e6..6dad941d89f5 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,12 +41,12 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "2ee24f768c41bc2ed9bd580d7797b185dffb550dafca59c2cd08b51965bcda3a",
-            "aarch64-linux": "78799ae4fdc7969acb152aa0f33f39bd5eaca2de3eafe817a13487b872abe43c",
-            "armv7l-linux": "1f32ac165dd1d01f1dcb8bfb881503369c7b739dd292034ef61e2ea75b852a2c",
-            "headers": "1xqgvsj7pq2j5yvg0yxa4l5l276dmj9zlpxmvy2g993bdypxj8zi",
-            "x86_64-linux": "be56b5b8451bda585b56e6a6a67757da2cb7ead59f036b6000431a51c0e0c79b"
+            "aarch64-darwin": "d6d0598d042ef4d146278d08d84deac9dde145eae31eb4f32ef46206d6bd6169",
+            "aarch64-linux": "30ed0b3672dd71672f6496fa0ba0c770ac7f8c6d9b38f01f615a6923b1541311",
+            "armv7l-linux": "8b8c211e334830b293f6039f91f2e68551715b6a862db28ae5efad5b318e1751",
+            "headers": "0qn8a49gydz2j8r665n9w8csa572z95mg05y342rwj13wkx9s26z",
+            "x86_64-linux": "c1f479c52747caf1510e17500e1c8a556d0e40802837bd48c5647a84688a3880"
         },
-        "version": "43.1.0"
+        "version": "43.1.1"
     }
 }
