From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.8.5.13-lts -> 26.8.30.8-lts
Date: Sun, 18 Oct 2026 07:34:45 +0000
Message-ID: <575515.patch.a68e6f73b2c3@nixpkgs.nixlore.dev>
In-Reply-To: <575515@nixpkgs.nixlore.dev>
References: <575515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575515/commits/a68e6f73b2c385cfa94c1fd44358ea18ed69195b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 4df5b00d4f99..d9a085f851df 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.5.13-lts";
-  rev = "ec5605431dacfc812affc406cc81ca398ca68174";
-  hash = "sha256-PKvk9iJoPFHB4dTHSWox2hPiTNt2EPlwZ/t3+Up9GsY=";
+  version = "26.8.30.8-lts";
+  rev = "da45179b6c6761981c969859d168dd93b2bfd550";
+  hash = "sha256-lCbe14CA5426EszHVFO7O7LAnXYwD9YOwcWYiLUuUu4=";
   lts = true;
 }
