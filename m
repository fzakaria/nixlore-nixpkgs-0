From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] discord-canary: 1.0.2365 -> 1.0.2421
Date: Sat, 31 Oct 2026 17:32:38 +0000
Message-ID: <581475.patch.60510dc866b9@nixpkgs.nixlore.dev>
In-Reply-To: <581475@nixpkgs.nixlore.dev>
References: <581475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581475/commits/60510dc866b980d246be66ef3aea5900555a0739
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/sources.json | 60 ++++++++++++++--------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index aa9886088c55..e4ba47ad5759 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -1,83 +1,83 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-78AilOeTSRLvcjfxmHxpp6UNygOkZcv+eBu9c0i082k=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/full.distro"
+      "hash": "sha256-PP9/WDCDo29g8LNRs48CLO5BDrm3FD8IO5mhOxijT2w=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-UQhBFrUD7FPgeGow5Zwt7qQHmWzxwqLZDp9/8bskd6k=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_cloudsync/1/full.distro",
+        "hash": "sha256-MDFhAo48LbCn6NKMjSEAfI9h1rINNZv/7nEyg2x5wQ0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-5Ngapmw7lL9MK7zVgnkD1oxxejVCd1+I3ny8PvGZPHA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_desktop_core/1/full.distro",
+        "hash": "sha256-htp+ZPiL6QDcVtU5nt8quM6vCv7X+jOL6253QRPDCw4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-jCfP+GIyeR3WxL/l7BAorB0L3qqN8hnesXtUHSd0TFc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_dispatch/1/full.distro",
+        "hash": "sha256-0+xN5bZWwtR6iHdTmxpGPmDU1kFuXUcJ8S3tBPEds2Y=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-y+07b1pBF3+ygpKS2qSalFBECAMtOyo0+eG0+lI2Vy0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_erlpack/1/full.distro",
+        "hash": "sha256-x3QajLN0OMrfKRqbFESaXgl/nCcLF+wmwUNXQhdH8Ng=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-T9NnOWpabk9c46ao37BknskA7SCbv03FHhfZMGYZoJw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_game_utils/1/full.distro",
+        "hash": "sha256-CaXQaxY3sV1iPvSvhZ6FVDboOqvnIXdXaBXRttYHkNk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-fdfT9JIMWk6PVIz2vtLrxjMeZB3dqjBn1XeOs50uRdw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_krisp/1/full.distro",
+        "hash": "sha256-zGJysXxi29KgCsjXKgLFU9UoNIZ8IjHNPHQNVgj9lNA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-ll1kgjzg8OCIjlPBHsAKkHledwkOsVE7r3IpCTZ8vUY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_modules/1/full.distro",
+        "hash": "sha256-EsBKL0sIVAxbTv0Fcr5cUNKgFyDWQBPqP4uZGXOEm98=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-MZCZ1O7t6stloArr79WjybhkIzjp1FvuSJb9RN+RV/s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_ndi/1/full.distro",
+        "hash": "sha256-/5CYs1db8em2EffBJK/Y1aUToxO3jIvfDi7psFY9X4o=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-hOpwdMOS3rfnvxBZDsZ0YJ0GbVmkprTVx0Tb3xAzZ48=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_rpc/1/full.distro",
+        "hash": "sha256-wKGronHUrpZMC98Gk0ozupWKVzL8bL50THccmxXMIvg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-bvAk7ndzGCvJx7FRJ5UfwGQtxHWMd8CcFCdW0TpK4NE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_spellcheck/1/full.distro",
+        "hash": "sha256-wXTg2ZvcyyUZoiWwNV9N2MY4n/S2WbcqNvHLteKK+/Q=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-CF9j3zaIbwfPSDu1fTKel4TbywWbQaWCi9VfPwOVMps=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_sysimg/1/full.distro",
+        "hash": "sha256-48yndoquz64EA2Aq2xn8CRnBeU8h0doxtyXAid26go4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-8X757Na2oz2/lT9wnXrm9lnF2I5fvKws5s3chyRln1A=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_utils/1/full.distro",
+        "hash": "sha256-hVftD4rXvGMUEg0+fK8YQ9kq4lVeWasDAHxcP2J4Zt0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-C/IINKGb5cMqjqjfzRoh+duEG3tvpomAPrAEKhoiGU8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_voice/1/full.distro",
+        "hash": "sha256-Zl2xwFCY5AoDRd9y5uL6YTB/pGeYjLh1PkEH779HXD0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-qvSpH2dK9/Kwe6/VZCtbEzk/zzA2/iqhsLlb5eeGgXM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2365/discord_zstd/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.2365"
+    "version": "1.0.2421"
   },
   "linux-development": {
     "distro": {
