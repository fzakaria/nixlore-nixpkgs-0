From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 25.10.3.100-stable -> 25.11.1.558-stable
Date: Tue, 02 Dec 2025 00:53:43 +0000
Message-ID: <466994.patch.9ef9dfdd6b9e@nixpkgs.nixlore.dev>
In-Reply-To: <466994@nixpkgs.nixlore.dev>
References: <466994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466994/commits/9ef9dfdd6b9e6d7793ea5a920cc3675f5ce57a23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 7ea3e84a9699..715663ae216d 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "25.10.3.100-stable";
-  rev = "1e703eae565a020b055213f9cecd60fb277263d2";
-  hash = "sha256-cElRzd/NLPpmNl/J89hmsg4JtFY4jmFLIbK6F8tuYnA=";
+  version = "25.11.1.558-stable";
+  rev = "16f22f3d744fe760e05f288124b1f32f539a35aa";
+  hash = "sha256-PJVw53iueh9kjWn7R7rgSVHokZq1Ot5GhRM1uSNY6o8=";
   lts = false;
 }
