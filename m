From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] cudaPackages.libcusparse: update changelog
Date: Tue, 28 Apr 2026 22:00:58 +0000
Message-ID: <514568.patch.5192c737102d@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/5192c737102d7da2950558b9043c36d5e892cc46
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libcusparse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libcusparse.nix b/pkgs/development/cuda-modules/packages/libcusparse.nix
index 959cbf8d343b..acb37065f95a 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse.nix
@@ -28,6 +28,6 @@ buildRedist {
       unstructured sparsity.
     '';
     homepage = "https://developer.nvidia.com/cusparse";
-    changelog = "https://docs.nvidia.com/cuda/cusparse";
+    changelog = "https://docs.nvidia.com/cuda/cusparse/";
   };
 }
