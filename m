From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.2.3.2-stable -> 26.2.4.23-stable
Date: Sat, 07 Mar 2026 18:13:53 +0000
Message-ID: <497660.patch.4e987ea9f8df@nixpkgs.nixlore.dev>
In-Reply-To: <497660@nixpkgs.nixlore.dev>
References: <497660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497660/commits/4e987ea9f8dfd8022cdf16eb21fb13759dbb9f2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index e842b99ebbe9..329db2bb4b2a 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.2.3.2-stable";
-  rev = "ba231782911b5f53713dc4a9ad6a7fcf5ac4bf89";
-  hash = "sha256-252cNixB1ca8m4AvtB2097+OhlSmG7Diz0MMyqxvExc=";
+  version = "26.2.4.23-stable";
+  rev = "94012846cb561e16e733935e23aceaea30f4b367";
+  hash = "sha256-Tkt8RcuXCYGy6wAbdlt2rI1eT1zMMtbposBv4T5efb4=";
   lts = false;
 }
