From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] dotnetCorePackages.dotnet_9.vmr: 9.0.11 -> 9.0.12
Date: Wed, 14 Jan 2026 22:43:33 +0000
Message-ID: <480189.patch.633c9c7786c8@nixpkgs.nixlore.dev>
In-Reply-To: <480189@nixpkgs.nixlore.dev>
References: <480189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480189/commits/633c9c7786c8df487ecffff9b5cbc73bc2a1bf88
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb4b72e1d90668beef56b7f05622198330aa3ee7)
---
 .../development/compilers/dotnet/9/release-info.json |  2 +-
 pkgs/development/compilers/dotnet/9/release.json     | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/9/release-info.json b/pkgs/development/compilers/dotnet/9/release-info.json
index 66de3688501f..03d47c2126a1 100644
--- a/pkgs/development/compilers/dotnet/9/release-info.json
+++ b/pkgs/development/compilers/dotnet/9/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-aw0pdmHxatJyIS9JFRb5kyqT6rHGivYiuUGQpWbrTW8=",
+  "tarballHash": "sha256-JIY/CVOvJLImJPbEE7ypzlOph/C3rUT07hiiy0LbrUs=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.9.0.111-servicing.25476.1.centos.9-x64.tar.gz",
   "artifactsHash": "sha256-reG0h30BetY0ApezKXdDBl6tOS4S3HRY5QLP2J/KPRU="
 }
diff --git a/pkgs/development/compilers/dotnet/9/release.json b/pkgs/development/compilers/dotnet/9/release.json
index 7f288f18b148..e37dc668ce6b 100644
--- a/pkgs/development/compilers/dotnet/9/release.json
+++ b/pkgs/development/compilers/dotnet/9/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "9.0.11",
+  "release": "9.0.12",
   "channel": "9.0",
-  "tag": "v9.0.112",
-  "sdkVersion": "9.0.112",
-  "runtimeVersion": "9.0.11",
-  "aspNetCoreVersion": "9.0.11",
+  "tag": "v9.0.113",
+  "sdkVersion": "9.0.113",
+  "runtimeVersion": "9.0.12",
+  "aspNetCoreVersion": "9.0.12",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "191254d6485c508af3f6f8ff5f20e91fa63ee39c"
+  "sourceVersion": "46e42120674fdd5fe1239797df142f8f6e7943b0"
 }
