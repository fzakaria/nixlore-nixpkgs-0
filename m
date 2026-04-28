From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] cudaPackages.libcurand: update changelog
Date: Tue, 28 Apr 2026 22:00:57 +0000
Message-ID: <514568.patch.880cbc38ad86@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/880cbc38ad86b45e580e52f913b05894a046fe16
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libcurand.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libcurand.nix b/pkgs/development/cuda-modules/packages/libcurand.nix
index e05287b1c2d0..6011878b16d3 100644
--- a/pkgs/development/cuda-modules/packages/libcurand.nix
+++ b/pkgs/development/cuda-modules/packages/libcurand.nix
@@ -19,6 +19,6 @@ buildRedist {
       efficiently perform communications between different GPUs.
     '';
     homepage = "https://developer.nvidia.com/curand";
-    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
+    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes/";
   };
 }
