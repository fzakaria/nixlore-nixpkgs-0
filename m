From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] clickhouse-lts: 26.8.37.168-lts -> 26.8.44.3-lts
Date: Mon, 23 Nov 2026 21:25:27 +0000
Message-ID: <592270.patch.f352a6f91e18@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/f352a6f91e184d5c018cf22fc2f466a6ed23fb83
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 814b3e0f01c2..d8ef88eabbbe 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.37.168-lts";
-  rev = "40e366b2afbe912fd1985c300b3ccaae2a2d5b54";
-  hash = "sha256-jr/xNxIhqmNgEBhVzMoXTBFIRR2H1AMLTMNfY8s7DL0=";
+  version = "26.8.44.3-lts";
+  rev = "46094a8d754e9c6b9412ac8db6c1486f07768119";
+  hash = "sha256-HfpIOFaWsMp2aGAwgW4IQRt4IqJr8Cfp9INPPaqRqa0=";
   lts = true;
 }
