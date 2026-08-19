From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 26.7.3.19-stable -> 26.7.4.58-stable
Date: Wed, 19 Aug 2026 12:44:57 +0000
Message-ID: <554297.patch.1d94508f0b52@nixpkgs.nixlore.dev>
In-Reply-To: <554297@nixpkgs.nixlore.dev>
References: <554297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554297/commits/1d94508f0b527cbfec872a580f6101ae7e2eaaa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 48dcfad383ca..faf4ff0315c8 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.7.3.19-stable";
-  rev = "c3c4a420478c7e8fbbde863bba1b0dc4ae0eec6b";
-  hash = "sha256-kPQhcObSNl967MQF2OrMf0+QH4cjXOixRZQ/aajRCVc=";
+  version = "26.7.4.58-stable";
+  rev = "9c16c358cd74722a52dc3e1f8e3f1d40135cfb05";
+  hash = "sha256-i8j9snTo5IwsxnoYb42Ao8arxSq01CwvNmFqojTgYKk=";
   lts = false;
 }
