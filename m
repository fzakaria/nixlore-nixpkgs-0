From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] electron_45-bin: 45.3.2 -> 45.3.4
Date: Wed, 18 Nov 2026 14:44:41 +0000
Message-ID: <589942.patch.8df5d2aa85a0@nixpkgs.nixlore.dev>
In-Reply-To: <589942@nixpkgs.nixlore.dev>
References: <589942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589942/commits/8df5d2aa85a032fcbc7b9ca1c6388e4d33e3be8c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.2...v45.3.4
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 7b0393b002e2..b168eddf2e4e 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "8bdf5d55fbcc2c348b5d34b9e87a364cd2947d00b7c8bfadc6cc50233cd79ac6",
-            "aarch64-linux": "e869334b60a1768b2cbb0ae066d25de333511cbb1957cdac9a345e120d41e11b",
-            "headers": "033ky9v4nws1w2c9icyxabvpaf86h5gig3vzcxhr87bbmsagv1wl",
-            "x86_64-linux": "0ae270dcca192d2f0a0e2be585307a2460f59303d76b7d19171fc6442d72a829"
+            "aarch64-darwin": "f3ac0124c48a6cc3aa9332caca0e913cc478cd3610a378881729ca33452caa72",
+            "aarch64-linux": "619d0431bc7653acb10af4f803538322b8665926daf0938b87e6139ffb004b9d",
+            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
+            "x86_64-linux": "696689916f56fc12dd3085527351751ff0845c37eda45df420fc0d7aecc841f3"
         },
-        "version": "45.3.2"
+        "version": "45.3.4"
     }
 }
