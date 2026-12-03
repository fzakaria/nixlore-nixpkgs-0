From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.8.44.3-lts -> 26.8.53.10-lts
Date: Thu, 03 Dec 2026 17:43:00 +0000
Message-ID: <597137.patch.32814f01291d@nixpkgs.nixlore.dev>
In-Reply-To: <597137@nixpkgs.nixlore.dev>
References: <597137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597137/commits/32814f01291d81df8afebfe8b32a42c377b31e88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index d8ef88eabbbe..c4528d31ad70 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.44.3-lts";
-  rev = "46094a8d754e9c6b9412ac8db6c1486f07768119";
-  hash = "sha256-HfpIOFaWsMp2aGAwgW4IQRt4IqJr8Cfp9INPPaqRqa0=";
+  version = "26.8.53.10-lts";
+  rev = "cb5e492e954c7689d2eb953a3a8665c160d8ac37";
+  hash = "sha256-jaX25FSP6/j4s9mkGUCoWsAWFMGcyiYKPZq2ejmclMs=";
   lts = true;
 }
