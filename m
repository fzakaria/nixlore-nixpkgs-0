From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] electron-chromedriver_42: 42.7.0 -> 42.7.1
Date: Thu, 23 Jul 2026 12:51:03 +0000
Message-ID: <544849.patch.96e22e823fd6@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/96e22e823fd6095734ea12fddda3c1dc9360cb6a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.7.0...v42.7.1
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 5722e424fe35..7feb7c727104 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -31,13 +31,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "132a4b6b33cfa5c9dfaaca8405c15f6d68b7c0b32de7df290be13ea774b65635",
-            "aarch64-linux": "60d1feb1bb9cb678d125e98eebf548dc8c7c4bd34f8d63dc910264601d647cb4",
-            "armv7l-linux": "76371d4a8a35552c68a46030540fe7eac712a5699b02591bb2cd9088ac41bf66",
-            "headers": "05ay892md7p872aii3kykl97nl082wmnnlb3hm2mwxpwwi0amzf1",
-            "x86_64-linux": "956dcc0304b21530167cc52bc8fafddcc9671fc832b5c7be29f8f2b5d1c434a9"
+            "aarch64-darwin": "86a51e959895606faea4d49e206cb343d61542f40a5814d636221176948e1054",
+            "aarch64-linux": "46f9a12160a0ddba75746a5d8e4d508a98a1ba757cd89dfa65a618805d5abc91",
+            "armv7l-linux": "ecdbdf8fa23e71c060e9bb0acab16e7887299b9a9534e43e1ffbfc7c308f0a9a",
+            "headers": "1aidb6q7hfz0569qm8ah77dgw2zzp157ls1kbs0ylsifgvxc0zkd",
+            "x86_64-linux": "3135cb825075c02456e05d45bf463284f79065002770ad00d2046c431fda1e77"
         },
-        "version": "42.7.0"
+        "version": "42.7.1"
     },
     "43": {
         "hashes": {
