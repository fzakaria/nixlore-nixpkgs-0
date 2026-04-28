From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] cudaPackages.nsight_compute: update changelog
Date: Tue, 28 Apr 2026 22:01:01 +0000
Message-ID: <514568.patch.95d1ab4aa22d@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/95d1ab4aa22d257faaa88e4d6d4c2ebf33b11e2c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nsight_compute.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index a698bba65a8b..2ea0ce26131d 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -132,7 +132,7 @@ buildRedist (
         own workflows.
       '';
       homepage = "https://developer.nvidia.com/nsight-compute";
-      changelog = "https://docs.nvidia.com/nsight-compute/ReleaseNotes";
+      changelog = "https://docs.nvidia.com/nsight-compute/ReleaseNotes/";
 
       mainProgram = "ncu";
     };
