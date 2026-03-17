From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] dotnetCorePackages.dotnet_10_0_2xx: 10.0.200 -> 10.0.201
Date: Tue, 17 Mar 2026 18:15:02 +0000
Message-ID: <500779.patch.76bfa8320555@nixpkgs.nixlore.dev>
In-Reply-To: <500779@nixpkgs.nixlore.dev>
References: <500779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500779/commits/76bfa83205559ceabfeb30e2d7b17d53871f6001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 317adb8506690a6edc30a50ea7f0d18ace27524e)
---
 .../compilers/dotnet/10_0_2xx/release-info.json    |  2 +-
 .../compilers/dotnet/10_0_2xx/release.json         | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json b/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
index 34945e5f3bb8..585720a4ef47 100644
--- a/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-goXFMhoHd3V4eFevv56YqNfVUDfDfnfmi0roDmaTYHY=",
+  "tarballHash": "sha256-ptjKhN11UPTHG9yaLrQQi3uUlGJjSCOIa7s0PpKBSnU=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/dotnet/source-build/Private.SourceBuilt.Artifacts.10.0.103-servicing.26075.103.centos.10-x64.tar.gz",
   "artifactsHash": "sha256-cR5qVJhCDC5O5es28aF3KAmD/AFmfuX6P15xh9vH1eM="
 }
diff --git a/pkgs/development/compilers/dotnet/10_0_2xx/release.json b/pkgs/development/compilers/dotnet/10_0_2xx/release.json
index 3cc95ff44305..48f1e150c769 100644
--- a/pkgs/development/compilers/dotnet/10_0_2xx/release.json
+++ b/pkgs/development/compilers/dotnet/10_0_2xx/release.json
@@ -1,11 +1,11 @@
 {
-  "release": "10.0.4",
+  "release": "10.0.5",
   "channel": "10.0",
-  "tag": "v10.0.200",
-  "sdkVersion": "10.0.200",
-  "runtimeVersion": "10.0.4",
-  "aspNetCoreVersion": "10.0.4",
+  "tag": "v10.0.201",
+  "sdkVersion": "10.0.201",
+  "runtimeVersion": "10.0.5",
+  "aspNetCoreVersion": "10.0.5",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "40cd698e5cfb2d90f436889726ee01f48d99f3ab",
-  "officialBuildId": "20260219.22"
+  "sourceVersion": "4d3023de605a78ba3e59e50c657eed70f125c68a",
+  "officialBuildId": "20260303.22"
 }
