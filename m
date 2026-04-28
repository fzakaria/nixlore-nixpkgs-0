From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/42] cudaPackages.cuda_nvprof: update changelog
Date: Tue, 28 Apr 2026 22:00:55 +0000
Message-ID: <514568.patch.28373b5b59d3@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/28373b5b59d3fb02cc4bbe7af63fff7df7af88e4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cuda_nvprof.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvprof.nix b/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
index 994e6ea1126d..404e52eaaadb 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
@@ -38,6 +38,6 @@ buildRedist {
       profiling data is collected, and may also be saved for later viewing by either `nvprof` or the Visual Profiler.
     '';
     homepage = "https://docs.nvidia.com/cuda/profiler-users-guide#nvprof";
-    changelog = "https://docs.nvidia.com/cuda/profiler-users-guide#changelog";
+    changelog = "https://docs.nvidia.com/cuda/profiler-users-guide/";
   };
 }
