From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zabbix72: 7.2.14 -> 7.2.15
Date: Fri, 19 Dec 2025 17:03:54 +0000
Message-ID: <472448.patch.a396617e91b2@nixpkgs.nixlore.dev>
In-Reply-To: <472448@nixpkgs.nixlore.dev>
References: <472448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472448/commits/a396617e91b244ceefd06c22d4647d1ce1a27c2e
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index b57b49931912..c28e623475e6 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -4,8 +4,8 @@ generic: {
     hash = "sha256-Pq5LxxL1MLLfZiTLoDziPimyoRrvrAttTCemTUJf38g=";
   };
   v72 = generic {
-    version = "7.2.14";
-    hash = "sha256-KgXP+c5x0R+dFBtPAJSirJVWmsy1awGWMfyEdQrqCVA=";
+    version = "7.2.15";
+    hash = "sha256-twEwY7nGJWoYX25gAe/31DuDGxg6o5Ez1u5STQVw6Fw=";
   };
   v70 = generic {
     version = "7.0.22";
