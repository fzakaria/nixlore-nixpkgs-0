From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.7.4.58-stable -> 26.7.5.10-stable
Date: Sat, 29 Aug 2026 07:48:36 +0000
Message-ID: <557623.patch.9c6e083fc9a9@nixpkgs.nixlore.dev>
In-Reply-To: <557623@nixpkgs.nixlore.dev>
References: <557623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557623/commits/9c6e083fc9a9b83239678f390b6be9043685c21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index faf4ff0315c8..9733a9c1cf30 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.7.4.58-stable";
-  rev = "9c16c358cd74722a52dc3e1f8e3f1d40135cfb05";
-  hash = "sha256-i8j9snTo5IwsxnoYb42Ao8arxSq01CwvNmFqojTgYKk=";
+  version = "26.7.5.10-stable";
+  rev = "c7d5ecce0dd9ac4a24ab6111d7cf66876eb59793";
+  hash = "sha256-WKV9Fieg/zntI/SAl0T9OPNPGvTbEdMZQbgtxdqX7uk=";
   lts = false;
 }
