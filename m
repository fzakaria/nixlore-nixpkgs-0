From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] cudaPackages.libnpp_plus: update changelog
Date: Tue, 28 Apr 2026 22:01:00 +0000
Message-ID: <514568.patch.0e98746aca4f@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/0e98746aca4fada24f10017f72c56e0366175988
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libnpp_plus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnpp_plus.nix b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
index 44e905570472..c97fa9a96f3f 100644
--- a/pkgs/development/cuda-modules/packages/libnpp_plus.nix
+++ b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
@@ -19,6 +19,6 @@ buildRedist {
       such as color conversion, image compression, filtering, thresholding, and image manipulation.
     '';
     homepage = "https://developer.nvidia.com/npp";
-    changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes";
+    changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes/";
   };
 }
