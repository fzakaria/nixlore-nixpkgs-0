From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.updater.updateInfo: fix `intellij-idea-oss` typo
Date: Sun, 11 Oct 2026 22:59:22 +0000
Message-ID: <573001.patch.aa7bfc747b04@nixpkgs.nixlore.dev>
In-Reply-To: <573001@nixpkgs.nixlore.dev>
References: <573001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573001/commits/aa7bfc747b04bc90a2505b83133de29f36ea26c6
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/updater/updateInfo.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/updateInfo.json b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
index 67c1d746eebc..13506a0efcc6 100644
--- a/pkgs/applications/editors/jetbrains/updater/updateInfo.json
+++ b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
@@ -39,7 +39,7 @@
       "aarch64-darwin": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg"
     }
   },
-  "intellij-dea-oss": {
+  "intellij-idea-oss": {
     "channel": "IU-RELEASE-licensing-RELEASE",
     "urls": {}
   },
