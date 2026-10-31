From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pkgsCross.aarch64-darwin.discord-canary: 0.0.1423 -> 0.0.1446
Date: Sat, 31 Oct 2026 17:32:39 +0000
Message-ID: <581475.patch.f4af46e231be@nixpkgs.nixlore.dev>
In-Reply-To: <581475@nixpkgs.nixlore.dev>
References: <581475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581475/commits/f4af46e231be40c60e5394d77a246e18aeea4707
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/sources.json | 76 ++++++++++++++--------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index e4ba47ad5759..ef4b7a362a00 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -321,98 +321,98 @@
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-SxN+gEIGyuTi4b4z0qc6DfGE6cs96wGrrr/CmjMkYPk=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/full.distro"
+      "hash": "sha256-cKoFMBSQxwMV8jS33yXroE2aVTNsLzzMK6Wcy832sx4=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-DQy8bbJdXgo/BRs6mAlhGSXQQUlnoXrCmnYc/L8xgbU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_cloudsync/1/full.distro",
+        "hash": "sha256-Pp/XTBnUGnNpLVO6bd4udexci0tPdL1pONtpxkKE9jg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-5Ngapmw7lL9MK7zVgnkD1oxxejVCd1+I3ny8PvGZPHA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_desktop_core/1/full.distro",
+        "hash": "sha256-htp+ZPiL6QDcVtU5nt8quM6vCv7X+jOL6253QRPDCw4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-rfUydoBDQ7qkg3CTuQ2GJkX7uU3pdmfVoIMFybojvSk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_dispatch/1/full.distro",
+        "hash": "sha256-b7Ufb3z3CxsE7wkAxpy1vw6AyM0qT/3a4C1K7UK8rAc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-NecHl6gACFsnOQW/Rkab9wRGuW5EHbD0zXZeveiHh6Q=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_erlpack/1/full.distro",
+        "hash": "sha256-kwy0XcKALyamyVjxsL+WUFTGBGGsA5wTiVha3xEO5DM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-Q4PDVcoee4GAOOE4z3U8kXNqp46JcFU1GeIhUpYnCm4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_game_utils/1/full.distro",
+        "hash": "sha256-d8Gh7UyyuvDQsVDxHgfRJHbzQa5Y06Nm9BiHRr+DwT4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-xW150vYWEk3ir3zbj9u2oh/gIpVS+N57ImfTrz7KQkI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_intents/1/full.distro",
+        "hash": "sha256-SXXdxw+Jsp2nMNIvMSVi6ll1Fx1uJQydJecLOCSZwTc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-k9mRXx7te6jkU/TfRi2fgCJbWRr2oUv/7fgH7r/AiPs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_krisp/1/full.distro",
+        "hash": "sha256-MAjIRCbazr5cxtGDrunBig2/Rw9PGLeLbzNfJDNevk8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-CtP2yD/MkEjB/JjL//VBvQJ34iGImkESS04i1hOnK4U=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_modules/1/full.distro",
+        "hash": "sha256-OTF6KdNkm+IYNcK1V5HDaCRj18SaBfjF+/WxiGh73qg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-ukkAck5N5DW7cxi0N9fvnT0/wlQiJn9z5zx1tTQAv8s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_ndi/1/full.distro",
+        "hash": "sha256-B0lZas9YPNvvgQT6yp4+1exvp5wgXn/j+zCD5BlyhKg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-viAGZVwoZjrsk74ny4qDRidV6cVZzHefQkn+Kc//H2w=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_notifications/1/full.distro",
+        "hash": "sha256-kYxFoT+byked8+V3AqqW7gcY5dIywIiUcTPv+Ws5qJc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-5C3ORXGKOHt6xQqlD/Q94dpbALKYG025hJEtXmLroqQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_rpc/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-gz47YSDfEm7Y+RjL5zMKrFM0Dz724Z9cClygMoX+ex0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_spellcheck/1/full.distro",
+        "hash": "sha256-d87Xbzi+7Em7Ft30KwOEvKvW9kGBQ+fPWiIfqziOzgQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-ee0ydy+Z7DeE8zbpwgmYecHBrsBWkf3X5xBHeEWBNVo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_sysimg/1/full.distro",
+        "hash": "sha256-qblpQSvluhm5X1gS9KVJz2WClnDSMG/ODylyluL2PC8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-ekPzEiLBHlYHn0LII7oO35qGfnx72AsS4YqFdc/y3fo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_utils/2/full.distro",
-        "version": 2
+        "hash": "sha256-wcReLVqrQOdu0NFx8+QsCqEgLrFlSZUENio1npYbsXM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_utils/1/full.distro",
+        "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-oDFgaWGy320+lWKhdibGr//gpxTwCvMUonGuFNpKsXs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_voice/2/full.distro",
-        "version": 2
+        "hash": "sha256-33c6WkxPjXYtU7wQmwFdgEH0SwmLXsjP6UQsd0RkzSg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_voice/1/full.distro",
+        "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-zwuWSzDAdGxUJDcHS63A2pVB4OGLBO+Lzr9B8zymMiw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_webauthn/1/full.distro",
+        "hash": "sha256-+loLcUlPHXrbBBPvmntQ0LQ/mwEh6pVZf9U3fFCeVL8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-mEuBMjRMS4M7b155fsJW8pH+1UxUV/5hjk+zXveXO3Q=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1423/discord_zstd/1/full.distro",
+        "hash": "sha256-LWG/jGFkTggOkvt2FlJiG3U0DtmU6QV3cLgNlUZH+dM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1423"
+    "version": "0.0.1446"
   },
   "osx-development": {
     "distro": {
