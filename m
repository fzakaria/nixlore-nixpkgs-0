From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-development: 0.0.92 -> 0.0.93
Date: Tue, 02 Dec 2025 12:50:12 +0000
Message-ID: <467111.patch.0d350c38beee@nixpkgs.nixlore.dev>
In-Reply-To: <467111@nixpkgs.nixlore.dev>
References: <467111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467111/commits/0d350c38beeebb943cb3e28cd89a3202bc394959
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fce4b3960781575e94c663da2118827abaf60225)
---
 .../instant-messengers/discord/sources.json   | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/sources.json b/pkgs/applications/networking/instant-messengers/discord/sources.json
index 8528dc25ed32..32ac01db0514 100644
--- a/pkgs/applications/networking/instant-messengers/discord/sources.json
+++ b/pkgs/applications/networking/instant-messengers/discord/sources.json
@@ -1,13 +1,13 @@
 {
   "linux-canary": {
-    "hash": "sha256-302oXjbkWNHaYQBUY1ZaY9f+7a5hJlesyLUMhZZCU/4=",
-    "url": "https://canary.dl2.discordapp.net/apps/linux/0.0.814/discord-canary-0.0.814.tar.gz",
-    "version": "0.0.814"
+    "hash": "sha256-hhrjKkXnhHm8gntPMGjst1eLu8xqube73lnbW5TEINY=",
+    "url": "https://canary.dl2.discordapp.net/apps/linux/0.0.819/discord-canary-0.0.819.tar.gz",
+    "version": "0.0.819"
   },
   "linux-development": {
-    "hash": "sha256-oG50YrXQUCnbn+rO0EeRjixeqvXYBdnyqdomdPfxfos=",
-    "url": "https://development.dl2.discordapp.net/apps/linux/0.0.92/discord-development-0.0.92.tar.gz",
-    "version": "0.0.92"
+    "hash": "sha256-1zlRLOxWUA7QNAMi2SRWCdnx1dbmkwWQSCl7Pyexoac=",
+    "url": "https://development.dl2.discordapp.net/apps/linux/0.0.93/discord-development-0.0.93.tar.gz",
+    "version": "0.0.93"
   },
   "linux-ptb": {
     "hash": "sha256-uz3QNIDzmB/4aLNRNgB1wzpNJlc8ous8aUvcqGaHE7c=",
@@ -15,14 +15,14 @@
     "version": "0.0.168"
   },
   "linux-stable": {
-    "hash": "sha256-PFJQV0+bYe5UhH17/pHaUEEO5xFJL/KfaGkHziNhCVk=",
-    "url": "https://stable.dl2.discordapp.net/apps/linux/0.0.116/discord-0.0.116.tar.gz",
-    "version": "0.0.116"
+    "hash": "sha256-PN1E8GjVopEPGW9ISb0y1Lo7nnj30CXylW0nTR1Pc6U=",
+    "url": "https://stable.dl2.discordapp.net/apps/linux/0.0.117/discord-0.0.117.tar.gz",
+    "version": "0.0.117"
   },
   "osx-canary": {
-    "hash": "sha256-r4MwAQps86XBKlMy9nFx0MD0Sjo9zmuB4aX4iaEWTfA=",
-    "url": "https://canary.dl2.discordapp.net/apps/osx/0.0.919/DiscordCanary.dmg",
-    "version": "0.0.919"
+    "hash": "sha256-bBimaZYUjkd7MwiqJiNjgQpiBOEUAVhTFOoQ/cnR+K0=",
+    "url": "https://canary.dl2.discordapp.net/apps/osx/0.0.923/DiscordCanary.dmg",
+    "version": "0.0.923"
   },
   "osx-development": {
     "hash": "sha256-x4i/bbaR4XjzyZGkVerUl8oxxhm01A+2tpN+UEtKwwc=",
@@ -35,8 +35,8 @@
     "version": "0.0.200"
   },
   "osx-stable": {
-    "hash": "sha256-G0jSuUgX05fqk4dmiJTqpbsIh7lnTRxcron989/diw0=",
-    "url": "https://stable.dl2.discordapp.net/apps/osx/0.0.368/Discord.dmg",
-    "version": "0.0.368"
+    "hash": "sha256-k4S9UyO2GLmT/nnR1BUcUVjhFvxjGeQv2tbuZzEh8Ro=",
+    "url": "https://stable.dl2.discordapp.net/apps/osx/0.0.369/Discord.dmg",
+    "version": "0.0.369"
   }
 }
