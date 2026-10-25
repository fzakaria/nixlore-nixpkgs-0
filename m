From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] electron-chromedriver_45: 45.0.0 -> 45.2.1
Date: Sun, 25 Oct 2026 17:31:31 +0000
Message-ID: <578912.patch.fac4aa97405a@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912/commits/fac4aa97405a1300df57944debe674806326a6d2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.0.0...v45.2.1
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 310c36e64886..dccd62c08015 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "cf4d339afac476fd2243e70ae13bb85aee369dd304264d7e496987da13ef7fc6",
-            "aarch64-linux": "1a01626457253700878259012ececf3893cd119764697ab8e252a85357923cdf",
-            "headers": "1xwf0ph68l3479v11n2rfzgyg8rfwi81whb10ngbalsc1v2jy68s",
-            "x86_64-linux": "2f9fe502402dfca1304454220db4c291055dff2148b4a4338707b50c45b713a5"
+            "aarch64-darwin": "cbea9e3abfc448c464a3c58321086b98052c9db609904910d4c59ad2c5b07d7d",
+            "aarch64-linux": "bf19f55bbc080aed060f6d160878cf753fbc762dae124482da1722dec97d58db",
+            "headers": "09p97lcjgcdlb71q3b6vmhx9xb8m2wpxhw77pinarjprkrgbldli",
+            "x86_64-linux": "3ebbeac302674e22919589b77643f6873d066ac169c7205593131ebd75244659"
         },
-        "version": "45.0.0"
+        "version": "45.2.1"
     }
 }
