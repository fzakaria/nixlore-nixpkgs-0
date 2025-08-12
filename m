From: "Igor Svistoun" <igor@svistoun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich.geodata: fix hash
Date: Tue, 12 Aug 2025 08:10:50 +0000
Message-ID: <433026.patch.c0f3ec57b36a@nixpkgs.nixlore.dev>
In-Reply-To: <433026@nixpkgs.nixlore.dev>
References: <433026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433026/commits/c0f3ec57b36ad987af2d7edbe4200a3dbec9946a
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/sources.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/sources.json b/pkgs/by-name/im/immich/sources.json
index 58ee68475040..2a87fcbc9a75 100644
--- a/pkgs/by-name/im/immich/sources.json
+++ b/pkgs/by-name/im/immich/sources.json
@@ -19,8 +19,8 @@
       "version": "1.137.3"
     },
     "geonames": {
-      "timestamp": "20250801182552",
-      "hash": "sha256-jfC/FgfeSz1tdtYc1EqQ/HJw5LlYQSyGntPuXv24JVY="
+      "timestamp": "20250812073904",
+      "hash": "sha256-1ZvFkaNdG5s25YwP5CsblvIFT4rlvNrCBiPNR+lAPTQ="
     }
   }
 }
