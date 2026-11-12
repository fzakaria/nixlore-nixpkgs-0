From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] electron_43-bin: 43.8.9 -> 43.8.10
Date: Thu, 12 Nov 2026 11:36:44 +0000
Message-ID: <587148.patch.5709af7dc189@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/5709af7dc18951465199e778362076b317d0cee5
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.9...v43.8.10
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index e259aa6c8305..5fc5393582d0 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "4009ceb8ede9ca15da8039d1c626496ec4795dca5fa6f2fe64611f6501b881b6",
-            "aarch64-linux": "cb2f091bc51c738388033526d80291bdb49aa1d9dad8dd1cafcf6421f8f6051d",
-            "armv7l-linux": "9ec8b7bb15fa6f148b1e08e874fae9f1de9a25ba610964d73779ff7ce4dd6945",
+            "aarch64-darwin": "4e63242d2e5e08b6cfc203304c6f62c561eea574cb4065a626d488b38bff78f7",
+            "aarch64-linux": "05db6b6a7005dff85c9324abb0d860f7fe6ffcdc372d194c4b53d1ffce56df04",
+            "armv7l-linux": "536bada8be5a9c5426a8c195d27ff212901a36fe08dc70a61bd2a8344cf27d33",
             "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
-            "x86_64-linux": "c3ded54175b5e6dee523858a43ff765b679bbbd119d6fc830e827c62b8ddcbe8"
+            "x86_64-linux": "657998e8d675aefd16f624b4771e7b9e8f6de34d6c11abfc9cf90d55894adc53"
         },
-        "version": "43.8.9"
+        "version": "43.8.10"
     },
     "44": {
         "hashes": {
