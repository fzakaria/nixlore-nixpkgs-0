From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.7.1.1315-stable -> 26.7.3.19-stable
Date: Mon, 10 Aug 2026 17:25:05 +0000
Message-ID: <551202.patch.49f4f5c4d4aa@nixpkgs.nixlore.dev>
In-Reply-To: <551202@nixpkgs.nixlore.dev>
References: <551202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551202/commits/49f4f5c4d4aa5a4a08cba00a6637f9b7bbde425a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 8c38f87f27cd..48dcfad383ca 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.7.1.1315-stable";
-  rev = "a6156303df65c307bdb8b66e9e9cc5637346a6b8";
-  hash = "sha256-jCUSLYmhRLIUvDw3JYDtqmcjW92aJBzfFHyCAtxvlsY=";
+  version = "26.7.3.19-stable";
+  rev = "c3c4a420478c7e8fbbde863bba1b0dc4ae0eec6b";
+  hash = "sha256-kPQhcObSNl967MQF2OrMf0+QH4cjXOixRZQ/aajRCVc=";
   lts = false;
 }
