From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.7.5.10-stable -> 26.8.2.7-lts
Date: Tue, 08 Sep 2026 12:23:59 +0000
Message-ID: <561239.patch.3d1d40ea0735@nixpkgs.nixlore.dev>
In-Reply-To: <561239@nixpkgs.nixlore.dev>
References: <561239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561239/commits/3d1d40ea07356633b582622a8277ef6b354e8163
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 9733a9c1cf30..7fd1e7a2c2ee 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.7.5.10-stable";
-  rev = "c7d5ecce0dd9ac4a24ab6111d7cf66876eb59793";
-  hash = "sha256-WKV9Fieg/zntI/SAl0T9OPNPGvTbEdMZQbgtxdqX7uk=";
+  version = "26.8.2.7-lts";
+  rev = "c2930599c56702022276de06657ed51d83f31a05";
+  hash = "sha256-AKEzqbWWfi04Llhw7R4MCEuWPrcyym1z59LR14OluRI=";
   lts = false;
 }
