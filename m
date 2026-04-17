From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix74: 7.4.8 -> 7.4.9
Date: Fri, 17 Apr 2026 09:01:25 +0000
Message-ID: <510827.patch.1a816ef4bffb@nixpkgs.nixlore.dev>
In-Reply-To: <510827@nixpkgs.nixlore.dev>
References: <510827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510827/commits/1a816ef4bffbe5db98fdc0ce30d2b115abdc8331
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 2822c00a3846..07f7fbd98bec 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,7 +1,7 @@
 generic: {
   v74 = generic {
-    version = "7.4.8";
-    hash = "sha256-qbRStsV00igpziBpOhqpyriL8PWFt6oqajrUyxTdOxw=";
+    version = "7.4.9";
+    hash = "sha256-+X7YkyghpR9kUQCt99SA6HWA606DhJwQT0T9VWrxr88=";
   };
   v70 = generic {
     version = "7.0.25";
