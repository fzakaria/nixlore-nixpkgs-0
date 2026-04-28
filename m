From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] cudaPackages.cuda_gdb: update changelog
Date: Tue, 28 Apr 2026 22:00:54 +0000
Message-ID: <514568.patch.bc3c8aeb4633@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/bc3c8aeb46337faec5f6f933707bb2d20a3b83f3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cuda_gdb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_gdb.nix b/pkgs/development/cuda-modules/packages/cuda_gdb.nix
index 8dc2812fd325..2db1f57651e1 100644
--- a/pkgs/development/cuda-modules/packages/cuda_gdb.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_gdb.nix
@@ -66,6 +66,6 @@ buildRedist {
       applications running on actual hardware.
     '';
     homepage = "https://docs.nvidia.com/cuda/cuda-gdb";
-    changelog = "https://docs.nvidia.com/cuda/cuda-gdb#release-notes";
+    changelog = "https://docs.nvidia.com/cuda/cuda-gdb/";
   };
 }
