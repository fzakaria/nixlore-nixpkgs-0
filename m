From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.3.17.110-lts -> 26.8.2.7-lts
Date: Sat, 05 Sep 2026 22:10:10 +0000
Message-ID: <560339.patch.51bfc5417675@nixpkgs.nixlore.dev>
In-Reply-To: <560339@nixpkgs.nixlore.dev>
References: <560339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560339/commits/51bfc5417675ae1fb07ea32bdf5ed7f7f0e83013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index b40df415a6d0..0b76486fbafc 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.3.17.110-lts";
-  rev = "59141459d999fabdcf3d1dd88cdd5ed6f10136ee";
-  hash = "sha256-d2PWzWyZNVC9gdT8WKkjK8zwnMVx2bMIje8Q8GnLQNc=";
+  version = "26.8.2.7-lts";
+  rev = "c2930599c56702022276de06657ed51d83f31a05";
+  hash = "sha256-AKEzqbWWfi04Llhw7R4MCEuWPrcyym1z59LR14OluRI=";
   lts = true;
 }
