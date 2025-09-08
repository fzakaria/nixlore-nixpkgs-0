From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix74: 7.4.0 -> 7.4.2
Date: Mon, 08 Sep 2025 15:50:43 +0000
Message-ID: <441237.patch.32fd00fd767b@nixpkgs.nixlore.dev>
In-Reply-To: <441237@nixpkgs.nixlore.dev>
References: <441237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441237/commits/32fd00fd767ba4d5c74fa134818895bcde3895f2
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index c0505b3735e8..b208cd9345a4 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,7 +1,7 @@
 generic: {
   v74 = generic {
-    version = "7.4.0";
-    hash = "sha256-e9VvzYM1nhFoLv9BLVOgzrnjmEPdveDwnrl/qsgKH6I=";
+    version = "7.4.2";
+    hash = "sha256-CNLVhNE5Cxzr8OUVKA6vNhFAXW/smGdpDkA4vSWcPvw=";
   };
   v72 = generic {
     version = "7.2.10";
