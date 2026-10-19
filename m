From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] electron_43-bin: 43.8.0 -> 43.8.1
Date: Mon, 19 Oct 2026 14:40:32 +0000
Message-ID: <576022.patch.8ad7dca2d1ab@nixpkgs.nixlore.dev>
In-Reply-To: <576022@nixpkgs.nixlore.dev>
References: <576022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576022/commits/8ad7dca2d1ab2e830cf9ad81437f10c88d2a7f12
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.0...v43.8.1
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 3c8bb2830fda..9839abb92104 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "092782de0f28b64f0f3d72117f61b2757808ca87d83eefb3d81fd46afc2fb0d5",
-            "aarch64-linux": "db71fffb4d63bbc59b028ff6c7d0ab47eb5b3b58b7b121a0cd51de22c9086292",
-            "armv7l-linux": "eb2a44134827539c263c760d0ba8db466d9eaf6f08b97a7004a084c34e286fc3",
-            "headers": "1xnkpjsnfsz83z1wplypwaf66wc3r74zbxq32sdpzzp2616gac41",
-            "x86_64-linux": "c7b7077d5f5c5389d68d2de1afd80493c3db8668ec9bebdbd72f1a8262b5d6f4"
+            "aarch64-darwin": "01bb5d8756d220002ed5f8dccfb5a01391c4b919667af7156257cf5252e3e8ae",
+            "aarch64-linux": "9b26d2a0a526ba136d5d6a3b3fa6365c00c982480afff0aac291e2adf1641369",
+            "armv7l-linux": "b16f1c282118e84a09ae11f920c5635650e79d5952ac7ae7e4fa066b569ac6e7",
+            "headers": "1ccbjqf42rlicz3r706mwrkpjcrzcsdzn1xyd81n80fg7khsah4f",
+            "x86_64-linux": "7e11ff34c837de9ffcdfad2a73be1905704a6c17eb6baf5763428f20e4975a79"
         },
-        "version": "43.8.0"
+        "version": "43.8.1"
     },
     "44": {
         "hashes": {
