From: "Igor Svistoun" <igor@svistoun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] immich.geodata: fix hash
Date: Wed, 20 Aug 2025 22:09:39 +0000
Message-ID: <435415.patch.0542ec13e27e@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/0542ec13e27eafcafea9f04198927fe06355a3c8
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0f3ec57b36ad987af2d7edbe4200a3dbec9946a)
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
