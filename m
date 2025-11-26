From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discord{,-ptb,-canary,-development}: update various
Date: Wed, 26 Nov 2025 15:15:00 +0000
Message-ID: <465284.patch.25255d846669@nixpkgs.nixlore.dev>
In-Reply-To: <465284@nixpkgs.nixlore.dev>
References: <465284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465284/commits/25255d8466697eb267841b888eba08234e6d0265
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit ef16b72d684e35deb22d2a07532ed051363ee104)
---
 .../instant-messengers/discord/sources.json   | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/sources.json b/pkgs/applications/networking/instant-messengers/discord/sources.json
index 580ba91c80ce..bd65ed193c41 100644
--- a/pkgs/applications/networking/instant-messengers/discord/sources.json
+++ b/pkgs/applications/networking/instant-messengers/discord/sources.json
@@ -1,8 +1,8 @@
 {
   "linux-canary": {
-    "hash": "sha256-kg0o5KyBohmnk/czUQLVsA1GV2P6DUQLy0KhMaj80Sk=",
-    "url": "https://canary.dl2.discordapp.net/apps/linux/0.0.811/discord-canary-0.0.811.tar.gz",
-    "version": "0.0.811"
+    "hash": "sha256-+MD6P9h5G6r5Vn/zwToJlHKFCvhPtUZ7HQwz2AF5EbM=",
+    "url": "https://canary.dl2.discordapp.net/apps/linux/0.0.812/discord-canary-0.0.812.tar.gz",
+    "version": "0.0.812"
   },
   "linux-development": {
     "hash": "sha256-oG50YrXQUCnbn+rO0EeRjixeqvXYBdnyqdomdPfxfos=",
@@ -20,23 +20,23 @@
     "version": "0.0.115"
   },
   "osx-canary": {
-    "hash": "sha256-67B2wZRZEOKutMPsrRlc96UZWShYLAgwOoF2/QzBgzE=",
-    "url": "https://canary.dl2.discordapp.net/apps/osx/0.0.867/DiscordCanary.dmg",
-    "version": "0.0.867"
+    "hash": "sha256-gKBXZgoZKLja2iu5DAJsumm2u3mXH5fiUq6qIGfhrvo=",
+    "url": "https://canary.dl2.discordapp.net/apps/osx/0.0.917/DiscordCanary.dmg",
+    "version": "0.0.917"
   },
   "osx-development": {
-    "hash": "sha256-PknNHr9txxp3+nO7FgHH7n04qx6p6Jzbs92/Hcfh13Y=",
-    "url": "https://development.dl2.discordapp.net/apps/osx/0.0.100/DiscordDevelopment.dmg",
-    "version": "0.0.100"
+    "hash": "sha256-x4i/bbaR4XjzyZGkVerUl8oxxhm01A+2tpN+UEtKwwc=",
+    "url": "https://development.dl2.discordapp.net/apps/osx/0.0.105/DiscordDevelopment.dmg",
+    "version": "0.0.105"
   },
   "osx-ptb": {
-    "hash": "sha256-AZ9enKJf6WZLELFLKrzeyAR/Q/pzD8SGvCPcInS8vsk=",
-    "url": "https://ptb.dl2.discordapp.net/apps/osx/0.0.192/DiscordPTB.dmg",
-    "version": "0.0.192"
+    "hash": "sha256-b+OrmbBf9S82plpN6FEsr+p6aekAvIKtBtCmWPLcrgY=",
+    "url": "https://ptb.dl2.discordapp.net/apps/osx/0.0.199/DiscordPTB.dmg",
+    "version": "0.0.199"
   },
   "osx-stable": {
-    "hash": "sha256-DHe0WwJOB3mm1HbQwEOJ9NWqxzhOBQynhjJXYSNvA/k=",
-    "url": "https://stable.dl2.discordapp.net/apps/osx/0.0.362/Discord.dmg",
-    "version": "0.0.362"
+    "hash": "sha256-YT3EPVd12aAXTFU0y+IiYF5HlW+tJXjGrZajpjsxcAA=",
+    "url": "https://stable.dl2.discordapp.net/apps/osx/0.0.367/Discord.dmg",
+    "version": "0.0.367"
   }
 }
