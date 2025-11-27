From: "zeldareal" <halinaszweda1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed floorp hash
Date: Thu, 27 Nov 2025 15:32:35 +0000
Message-ID: <465647.patch.270a0c67295b@nixpkgs.nixlore.dev>
In-Reply-To: <465647@nixpkgs.nixlore.dev>
References: <465647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465647/commits/270a0c67295bafe493efef95857678a245ae8ad4
X-GitHub-Login: zeldareal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/floorp-bin-unwrapped/sources.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
index 17588bf77ae8..441229d7346f 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/sources.json
@@ -7,7 +7,7 @@
     },
     "x86_64-linux": {
       "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.7.0/floorp-linux-x86_64.tar.xz",
-      "sha256": "8e97cbac7090cc3734eb63ce23e69495a0080dc881c6123b1b3b18bc7b6def62"
+      "sha256": "jpfLrHCQzDc062POI+aUlaAIDciBxhI7GzsYvHtt72I="
     },
     "aarch64-darwin": {
       "url": "https://github.com/Floorp-Projects/Floorp/releases/download/v12.7.0/floorp-macOS-universal.dmg",
