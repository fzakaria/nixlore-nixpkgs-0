From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud: 9.1.0 -> 9.2.0
Date: Fri, 27 Nov 2026 22:12:36 +0000
Message-ID: <594357.patch.b0d06a5e991e@nixpkgs.nixlore.dev>
In-Reply-To: <594357@nixpkgs.nixlore.dev>
References: <594357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594357/commits/b0d06a5e991eba35fa685a3968687de0b4751a40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 717078c78a77..24245b5fd9e9 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "9.1.0";
+  version = "9.2.0";
   production = false;
-  hash = "sha256-AZr4JB6PmCx1jqYzzETU/QgTMlDcmu31KQEhDzZbW8s=";
+  hash = "sha256-teSXFj5GVVEE657iP0uQEe/aUXtwoaCNRsLWd9KhcTI=";
   webVersion = "8.2.2";
   webHash = "sha256-HyuHWi4G39MN6rQpqbduCbcmKqOQhMHpxKzwn2XpEM8=";
   webPnpmDepsHash = "sha256-n6zv/QpZw81qDrFP/QmU3VTf+zbX0Vn2SpemB1MvfNA=";
