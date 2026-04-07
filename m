From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.21.11 -> 26.1.2
Date: Tue, 07 Apr 2026 09:56:35 +0000
Message-ID: <507556.patch.1d7088c68584@nixpkgs.nixlore.dev>
In-Reply-To: <507556@nixpkgs.nixlore.dev>
References: <507556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507556/commits/1d7088c685847cc63e64583a06494f58c10eccd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/versions.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index b9efdc695553..ac403058dc95 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -1,4 +1,10 @@
 {
+  "26.1": {
+    "sha1": "97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51",
+    "url": "https://piston-data.mojang.com/v1/objects/97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51/server.jar",
+    "version": "26.1.2",
+    "javaVersion": 25
+  },
   "1.21": {
     "sha1": "64bb6d763bed0a9f1d632ec347938594144943ed",
     "url": "https://piston-data.mojang.com/v1/objects/64bb6d763bed0a9f1d632ec347938594144943ed/server.jar",
