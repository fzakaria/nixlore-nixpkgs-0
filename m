From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] cudaPackages.nsight_systems: update changelog
Date: Tue, 28 Apr 2026 22:01:02 +0000
Message-ID: <514568.patch.aeb397a40a7e@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/aeb397a40a7e8946763c21597fe7e7a9f7a95b3c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 9c16c19ded5d..f932288d5b2d 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -173,7 +173,7 @@ buildRedist (
         size of CPUs and GPUs, from large servers to our smallest systems-on-a-chip (SoCs).
       '';
       homepage = "https://developer.nvidia.com/nsight-systems";
-      changelog = "https://docs.nvidia.com/nsight-systems/ReleaseNotes";
+      changelog = "https://docs.nvidia.com/nsight-systems/ReleaseNotes/";
     };
   }
 )
