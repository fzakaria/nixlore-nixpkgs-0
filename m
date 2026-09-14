From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] electron_43-bin: 43.7.1 -> 43.7.2
Date: Mon, 14 Sep 2026 14:35:27 +0000
Message-ID: <563238.patch.f878453ab132@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/f878453ab132ab9b11759ee5ef4a59e0301c6ab0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.1...v43.7.2
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 19bd22d10973..090072e94bc7 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "1d2568dba8503f24ee123d3015f8a4cd23a8eb667911fb5dcd0a4bd2fe46706a",
-            "aarch64-linux": "9152782bad4017c5fdbcde05af53f168c19f9a723abaa3d15e8e13699170270f",
-            "armv7l-linux": "6c0280ac9674d935fa5db628d0a4f3328338b524e0ca2ffed1d328cc61b9eede",
-            "headers": "1yyscjw8pmn4lj9i9hzd3ygvmcmj9mbigkh502xgf9b93y772gf4",
-            "x86_64-linux": "9dda7370e2847be511a638d3461ccf4979cdd4d87280685241845a13d753a2df"
+            "aarch64-darwin": "0cf17a94bb59fceb85f2186dea3556a29b6fe9feac469f9d22e3964c81951d92",
+            "aarch64-linux": "78a88bd13602f07636ee8a966782697eb1de7382cb295619941e83085f08202f",
+            "armv7l-linux": "8f16cd54152b3dae74f9c1e651c864660661027afd7291a473242ff856264c4c",
+            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
+            "x86_64-linux": "93d9804bd364e495cc6be7a3138801a046a44d33d60930ba0d68037535c09c89"
         },
-        "version": "43.7.1"
+        "version": "43.7.2"
     },
     "44": {
         "hashes": {
