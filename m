From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ersatztv: update aspnetcore assets for runtime 10.0.2
Date: Wed, 14 Jan 2026 02:01:20 +0000
Message-ID: <479908.patch.7eac5495a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <479908@nixpkgs.nixlore.dev>
References: <479908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479908/commits/7eac5495a3a8b306538bb663172eec631f1d5c41
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 3b58de4b7652..84491619138b 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -311,8 +311,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.App.Internal.Assets",
-    "version": "10.0.1",
-    "hash": "sha256-uLFPj9khqw6mtxY1fpxaRFYKPo5GuDurtYk3eTa6IDw="
+    "version": "10.0.2",
+    "hash": "sha256-nh+JRXHTI01RUDFeEw4yep4iMxci5R7zKyRX2Tkd/mc="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
