From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/43] electron_44-bin: 44.4.1 -> 44.4.2
Date: Mon, 14 Sep 2026 14:35:29 +0000
Message-ID: <563238.patch.f88aeb20878d@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/f88aeb20878d87997b682ccf8a9508345b535ebb
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.4.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.4.1...v44.4.2
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 090072e94bc7..102da0764eba 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "9ff18dff15a0661d7b6c0bb5965f450006c7bd15db0a3b2184a6f7bf13410a7e",
-            "aarch64-linux": "5b8ee1eb6a1b91710635de80958997045d351648790ca0cc15a0ef4831c7af7e",
-            "headers": "1yqj2x7675nfz5b2pczi96inq1x3rf0xcccd828q95pgg19k4snn",
-            "x86_64-linux": "4a5cb9b3c84eefc3e68df178fbb31bd7c5c9a07fa19f173c84ea058cbe8190aa"
+            "aarch64-darwin": "52f8354eacad1dbe43ee12345b0fa9e1fc7de137f77571abbe12efbbc896aad8",
+            "aarch64-linux": "8e4db729303660d018ed7fc004b289362da83ff2ff8880bdccd3deb78a9ea1a8",
+            "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
+            "x86_64-linux": "ad71063e77da29a647f872b090478f9fa9ccffd67de7b2ae6315409cf1f13436"
         },
-        "version": "44.4.1"
+        "version": "44.4.2"
     }
 }
