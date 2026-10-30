From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.8.30.8-lts -> 26.8.34.13-lts
Date: Fri, 30 Oct 2026 19:43:03 +0000
Message-ID: <581103.patch.d9502b209178@nixpkgs.nixlore.dev>
In-Reply-To: <581103@nixpkgs.nixlore.dev>
References: <581103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581103/commits/d9502b20917865f13b9714346cd22e4a2c5b6a25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index d9a085f851df..0765a7eb4c06 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.30.8-lts";
-  rev = "da45179b6c6761981c969859d168dd93b2bfd550";
-  hash = "sha256-lCbe14CA5426EszHVFO7O7LAnXYwD9YOwcWYiLUuUu4=";
+  version = "26.8.34.13-lts";
+  rev = "e0cfed8d5e66d0e226afa2258a5956e3e22abff9";
+  hash = "sha256-hmO2a6AIc0wfmIu0g/f3O6GnR6W8KcEfco6tZtug5b0=";
   lts = true;
 }
