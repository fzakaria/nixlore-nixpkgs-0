From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/43] electron-chromedriver_44: 44.4.1 -> 44.4.2
Date: Mon, 14 Sep 2026 14:35:30 +0000
Message-ID: <563238.patch.6ec0fbc9e55e@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/6ec0fbc9e55e290056a47ea32cf891fb6e8bf2ab
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.4.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.4.1...v44.4.2
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 793323058d77..5acfb61af59f 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "1aa370f794d053fff34820abaecb08d255e29663e8c80909730aa22122f3d506",
-            "aarch64-linux": "03f410023b47d4004ca7f84c61e0eff0bd880fb560f4498085c446461ff2988f",
-            "headers": "1yqj2x7675nfz5b2pczi96inq1x3rf0xcccd828q95pgg19k4snn",
-            "x86_64-linux": "9d9e66464ef49fd647f5daf1cd8fd6f2e521cce79898c95df0dc988f71983cab"
+            "aarch64-darwin": "8f1bef56d041c0d6fce1da28f5fa1d0db30b3d663e6abd0abe4e45bfb8fa323c",
+            "aarch64-linux": "a99a4eea47b409864aa6524e290b56f93842822f819133d02a39fda07b5f07c5",
+            "headers": "07qjxn071d21rcadjsawdvq3dj8ypsbkkq0nhr8bj0k4vzxigya0",
+            "x86_64-linux": "c713763f9bf5cf5d6e733ba0f0863c7196c4561a76a0fab6f5c8a86f6e51c405"
         },
-        "version": "44.4.1"
+        "version": "44.4.2"
     }
 }
