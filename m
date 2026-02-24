From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] electron_40-bin: 40.6.0 -> 40.6.1
Date: Tue, 24 Feb 2026 22:07:31 +0000
Message-ID: <493809.patch.30029a9cb0a8@nixpkgs.nixlore.dev>
In-Reply-To: <493809@nixpkgs.nixlore.dev>
References: <493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493809/commits/30029a9cb0a8b083e93543bcccc0faa85af84aaf
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.6.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.6.0...v40.6.1
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 325e6e904962..2f9bd5968d42 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -34,13 +34,13 @@
     },
     "40": {
         "hashes": {
-            "aarch64-darwin": "50eb91f1ecd5113b8b2483f00116f5c4a0a473f4684fac37da4293abcd7beef3",
-            "aarch64-linux": "1cba86b71861290d6c829607b124de6bc2cc6a79fff7b0465a901fff2b615938",
-            "armv7l-linux": "7dd127270520fbf2dc81bf310aba832c7194cc98807de1ae4c32b576b8a93d9b",
-            "headers": "01bby8wpmh4x3723674jx888k9zsdb5vr6pbp5xyx9595gp4pg2x",
-            "x86_64-darwin": "3d87f73c023ca2799c54f6b70f4d4a93de6b499d1e30ae1051ac16fcba0ab47c",
-            "x86_64-linux": "900e5b747b633c41e80b8722a4507c4749179c54167fd48e167e1d66d4836cc7"
+            "aarch64-darwin": "1882baecdcb4cdedb69e89cadf51fa21c4b3ba87ce0c1cfbffa10234907587cb",
+            "aarch64-linux": "55798f7940332aacdac97523dc0ca480e32fa14088f4894d0a4d1bbeabc26d65",
+            "armv7l-linux": "7d5e7848cb78659fe51d3996db559a01fbd53d143592158e3a6f774c1a202907",
+            "headers": "1f398chh7m54l6vq52wkcml3r71q2w7kaz1kdl1r8w5pish9gk8i",
+            "x86_64-darwin": "531e8bf7acb6fc1f3a6a3a8c3501a3563bbfe6bd1d49f02872bca3e71d32054a",
+            "x86_64-linux": "08e551dacaa253599ed1e643fbd404d89414cb278c7f96540a71bfcf0d660e07"
         },
-        "version": "40.6.0"
+        "version": "40.6.1"
     }
 }
