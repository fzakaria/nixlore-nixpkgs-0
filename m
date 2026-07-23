From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] electron-chromedriver_43: 43.1.1 -> 43.2.0
Date: Thu, 23 Jul 2026 12:51:05 +0000
Message-ID: <544849.patch.154de68c3e44@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/154de68c3e448ad5b4dc9e306578c4237263c477
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.1.1...v43.2.0
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 7feb7c727104..d5e3a11ae769 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,12 +41,12 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "09ad8198bb8ae4360f369d7bda8bf4f3dd442ae9a4b6c545ed095ba7a29fe308",
-            "aarch64-linux": "5b4b8a216f1cb5ced87fe1752d367b10af1c4555eb558b2e5fda7bc13bc46194",
-            "armv7l-linux": "ab6c6bedc4e8a1840518f74a81bf70c0c8d9ff49e255492301d1e74e1bc449ec",
-            "headers": "0qn8a49gydz2j8r665n9w8csa572z95mg05y342rwj13wkx9s26z",
-            "x86_64-linux": "772167da064a7e723be3e5152342484365e92c08bb776f0397b4e7584fbba772"
+            "aarch64-darwin": "a171d9b03328faf922a1046d822a7a318e8c5409932f16784e4df50c561ed867",
+            "aarch64-linux": "e065867528f16c723ba0eeedefb8b5bdacf3c18f083424bb9dbb2efb443807d6",
+            "armv7l-linux": "5c77f04d36705f8cc554aa83faa0187c6e181471e62d28713576dafb08b7742a",
+            "headers": "0jxrbsi1ipzkq3ah7vbqd3glzd423603ii1d1i7kabirxmxra5kk",
+            "x86_64-linux": "a7b40eb8e0dfcc98f0e9e08a62b769fe8a191990e263929b98e1b565ba44f06e"
         },
-        "version": "43.1.1"
+        "version": "43.2.0"
     }
 }
