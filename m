From: "Jakub Szturomski" <szturomski@jakub.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update goland version to 2025.2.0.1
Date: Tue, 19 Aug 2025 13:17:32 +0000
Message-ID: <434990.patch.4e828ddcbc45@nixpkgs.nixlore.dev>
In-Reply-To: <434990@nixpkgs.nixlore.dev>
References: <434990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434990/commits/4e828ddcbc45e9aaed351d532d2b9fdf31457ece
X-GitHub-Login: nxm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 2bf5d6f48a31..acc0f3f978ec 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -43,10 +43,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "d285c10055af9002db8c913557535ba46e3158c5733b236add3d71f93873e85a",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.tar.gz",
-      "build_number": "252.23892.449"
+      "version": "2025.2.0.1",
+      "sha256": "6a835b97bfa86938b45c902f3aad8b3c9c5265840473404c1d664149b0bd7434",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1.tar.gz",
+      "build_number": "252.23892.530"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
