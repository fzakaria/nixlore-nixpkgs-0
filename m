From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] electron-chromedriver_42: 42.11.3 -> 42.11.12
Date: Fri, 09 Oct 2026 08:28:14 +0000
Message-ID: <572052.patch.4fedf8e1c393@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/4fedf8e1c393912e740014687fe21e8985231a2c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.12
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.3...v42.11.12
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 0d518e428d7f..9471cb1d18da 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -45,14 +45,14 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "ccb254d7be31327137ba0ca7550b4ab3881fc5392e91fcc70fe30887dda7dc87",
-            "aarch64-linux": "c490ddc2f45125dd610707c5cdcfec107d5da872fce72954179948e4afc74842",
-            "armv7l-linux": "634afe67b72ca4a853c9848861a07d9896bf9c6a02c354e35cbf72c6f3df07e2",
-            "headers": "14vvshfrkfw57xh0nlw3q0m2571ckcmzvnz9k88hd881fzqhydra",
-            "x86_64-darwin": "c2f1a1fcc466c959caed38658187ee3f4bbec7a9eaf1b05c9de8d5f1304104ac",
-            "x86_64-linux": "655911685cdcaf74210ded16dd1dc3785555b6160a5916a929fb9a843e36ee82"
+            "aarch64-darwin": "d5aefe4fa2bbf1b0852edbab9b8d9b2c4fbeb4e96d81fc4524905a8250d762d3",
+            "aarch64-linux": "36f3d0bead3136242135a511a93917f0e851faf815da9e3a099b19db1f9db762",
+            "armv7l-linux": "bababcbdecc29ee6fc7e85cd0fc4d0d680eb998260a665e7a242b160f790a9fa",
+            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
+            "x86_64-darwin": "7a5f2fdf38f685a620b72d53b20504b5566e6a92fd37a5cdb2c5bfa36d3baa94",
+            "x86_64-linux": "1bbda08beb6c34bb9b0a463cdddeb549db3b886b81bf9d8c34f3dcb51cfe25a9"
         },
-        "version": "42.11.3"
+        "version": "42.11.12"
     },
     "43": {
         "hashes": {
