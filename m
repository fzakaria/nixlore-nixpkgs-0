From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket, racket-minimal: 8.18 -> 9.0
Date: Thu, 27 Nov 2025 19:06:20 +0000
Message-ID: <465707.patch.43fb5d07729f@nixpkgs.nixlore.dev>
In-Reply-To: <465707@nixpkgs.nixlore.dev>
References: <465707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465707/commits/43fb5d07729fe093e3069a82fe0a73ba9e2fce50
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://blog.racket-lang.org/2025/11/racket-v9-0.html
---
 pkgs/by-name/ra/racket/manifest.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/racket/manifest.json b/pkgs/by-name/ra/racket/manifest.json
index 39447754c36f..28f29922de37 100644
--- a/pkgs/by-name/ra/racket/manifest.json
+++ b/pkgs/by-name/ra/racket/manifest.json
@@ -1,11 +1,11 @@
 {
-  "version": "8.18",
+  "version": "9.0",
   "full": {
-    "filename": "racket-8.18-src.tgz",
-    "sha256": "65477c71ec1a978a6ee4db582b9b47b1a488029d7a42e358906de154a6e5905c"
+    "filename": "racket-9.0-src.tgz",
+    "sha256": "a05f54103789477da8e6facabb777049477c4c3998c5865c0d7ce285d3577411"
   },
   "minimal": {
-    "filename": "racket-minimal-8.18-src.tgz",
-    "sha256": "24b9cf8365254b43bac308192c782edfbd86363df1322c4e063b797ed0f7db66"
+    "filename": "racket-minimal-9.0-src.tgz",
+    "sha256": "2c9dc012acbd980e10c60db5071e1e4597e6d12469832a80a44beab2b62ec3fe"
   }
 }
