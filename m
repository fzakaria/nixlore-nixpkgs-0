From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/82] rPackages.TCGAbiolinksGUI_data: upgrade
Date: Fri, 31 Oct 2025 23:06:37 +0000
Message-ID: <457385.patch.f1be6b355923@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/f1be6b355923c363bf05954c53a9ba87f89619b3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.29 disappeared since release
---
 pkgs/development/r-modules/bioc-experiment-packages.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
index 9c793da8070f..cf2efcb413ec 100644
--- a/pkgs/development/r-modules/bioc-experiment-packages.json
+++ b/pkgs/development/r-modules/bioc-experiment-packages.json
@@ -1241,8 +1241,8 @@
     },
     "TCGAbiolinksGUI_data": {
       "name": "TCGAbiolinksGUI.data",
-      "version": "1.29.0",
-      "sha256": "1raa542lr269jr568qkh9wpragsrvgmvgimmn7dnzm1kzbrf1p2x",
+      "version": "1.30.0",
+      "sha256": "0pb16qz7a3dn89bibg9l2jnyb5xr7h5ndj5s31nskx2y5fwxrxf3",
       "depends": []
     },
     "TCGAcrcmRNA": {
