From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 25.11.2.24-stable -> 25.12.1.649-stable
Date: Sun, 21 Dec 2025 22:35:35 +0000
Message-ID: <473099.patch.de1c6e1643fd@nixpkgs.nixlore.dev>
In-Reply-To: <473099@nixpkgs.nixlore.dev>
References: <473099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473099/commits/de1c6e1643fd44ff8c6ce2015137d2a4e754a58d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 35442e240b4a..247d6cb44a31 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.11.2.24-stable";
-  rev = "d4877847359927d773d68ffa781d127839671935";
-  hash = "sha256-6cFziK+ZTehCv4Ez3MoMlnI0vFWXsAZEzKvWecrRclc=";
+  version = "25.12.1.649-stable";
+  rev = "bf4280aa19d3bade619578a749919e25ce490861";
+  hash = "sha256-0lxB/MXLUmO7Bzqj23EfPPBb3IePr/fmjPwg8EzaTVQ=";
   lts = false;
 }
