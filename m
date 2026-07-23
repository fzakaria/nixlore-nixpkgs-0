From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] electron-chromedriver_43: 43.1.0 -> 43.1.1
Date: Thu, 23 Jul 2026 12:50:56 +0000
Message-ID: <544849.patch.acc1fac4b5fb@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/acc1fac4b5fb1d2d2b794c76747c6825301463db
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.1.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.1.0...v43.1.1
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index d2483cdf45b5..5d9eb73b4cfe 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,12 +41,12 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "733c8fd5b80e761739cc776c1c6777115bd39cf86d825e895d996734ee3f3515",
-            "aarch64-linux": "7bdc6d18aafb3aa434374998bbfccdd2087b9495745dd134c06e5f74eafa95d5",
-            "armv7l-linux": "77a395bb4f4046fb43de81e9eac4b3f5d7d0f5911f2262bcd110bfe2ad1f3076",
-            "headers": "1xqgvsj7pq2j5yvg0yxa4l5l276dmj9zlpxmvy2g993bdypxj8zi",
-            "x86_64-linux": "e946ae6cad7dc279431e841e0bc19ba4e0dc16a82c5a9c1f7c4d9f3925e5b39a"
+            "aarch64-darwin": "09ad8198bb8ae4360f369d7bda8bf4f3dd442ae9a4b6c545ed095ba7a29fe308",
+            "aarch64-linux": "5b4b8a216f1cb5ced87fe1752d367b10af1c4555eb558b2e5fda7bc13bc46194",
+            "armv7l-linux": "ab6c6bedc4e8a1840518f74a81bf70c0c8d9ff49e255492301d1e74e1bc449ec",
+            "headers": "0qn8a49gydz2j8r665n9w8csa572z95mg05y342rwj13wkx9s26z",
+            "x86_64-linux": "772167da064a7e723be3e5152342484365e92c08bb776f0397b4e7584fbba772"
         },
-        "version": "43.1.0"
+        "version": "43.1.1"
     }
 }
