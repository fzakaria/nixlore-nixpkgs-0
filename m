From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 25.11.1.558-stable -> 25.11.2.24-stable
Date: Mon, 08 Dec 2025 11:50:32 +0000
Message-ID: <468953.patch.61966a21d295@nixpkgs.nixlore.dev>
In-Reply-To: <468953@nixpkgs.nixlore.dev>
References: <468953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468953/commits/61966a21d295ea35333153dff4bad91e57ba447b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 715663ae216d..35442e240b4a 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.11.1.558-stable";
-  rev = "16f22f3d744fe760e05f288124b1f32f539a35aa";
-  hash = "sha256-PJVw53iueh9kjWn7R7rgSVHokZq1Ot5GhRM1uSNY6o8=";
+  version = "25.11.2.24-stable";
+  rev = "d4877847359927d773d68ffa781d127839671935";
+  hash = "sha256-6cFziK+ZTehCv4Ez3MoMlnI0vFWXsAZEzKvWecrRclc=";
   lts = false;
 }
