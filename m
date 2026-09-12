From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-cdk-cli: 2.1139.0 -> 2.1141.0
Date: Sat, 12 Sep 2026 20:00:47 +0000
Message-ID: <562679.patch.146951eb5dc5@nixpkgs.nixlore.dev>
In-Reply-To: <562679@nixpkgs.nixlore.dev>
References: <562679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562679/commits/146951eb5dc5ff448e45c60349db9d4e7461745f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-cdk-cli/missing-hashes.json        | 20 +++++++++----------
 pkgs/by-name/aw/aws-cdk-cli/package.nix       |  6 +++---
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json b/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json
index 4a3d0cd53f7c..a58534ac83ff 100644
--- a/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json
+++ b/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json
@@ -51,16 +51,16 @@
   "@esbuild/win32-ia32@npm:0.28.2": "51d216d2a9cdc1ae2407ac88c4ea02be5b5cc9c618cfd846946b5691f9513de762e6a718222c3de02b14426b4939e040c98de7d424994837bed6ecbb1347b9ff",
   "@esbuild/win32-x64@npm:0.28.1": "8d658b74ed9b7494b3799093551d4c928a7916865ed42d00a135156cbd08612b53072e9e424f0687c10a93a444d30d6b0294b6a1d5fdba78078d706646ba558f",
   "@esbuild/win32-x64@npm:0.28.2": "b109c1080e6ff5fcd9da0c61a6915d296837702234609b737284c01c38cc3a245caa351702da27114ae9cd17c4a577a5674375c4138269f63a578e46f6686066",
-  "@nx/nx-darwin-arm64@npm:22.7.8": "bc5e8ec97a136e6fd83fe76d0ab88689d4e17b89b57bec271b37802453522cc43fcd87eb3c4cf5096b566e579004f088d08824d75215a45498fef045edc5562f",
-  "@nx/nx-darwin-x64@npm:22.7.8": "b7020ed4326892493d0cd0aa1239612e16c1f60272ae2ed7f3a5b2b3d2baa936554f96bcaceb2feeb1e7050cf2c043ab8749cb2d3350b92c08435347fbfcd66e",
-  "@nx/nx-freebsd-x64@npm:22.7.8": "6fa3b5386476a80a6f16bd386299d60f4ec333ac05eb6fae8d75d116a380cfc32b901feeaf88e153100db56f66aefdf8a5875abfc3d5e895e916de7a9b0a283e",
-  "@nx/nx-linux-arm-gnueabihf@npm:22.7.8": "6b474dcddc19dc859d86d0e8a9bed595016b94b795c1ecc1fbdea66eecc8d5896114bb646e5ca7252b616691a69e4b988ebf08b3bfc03923c1f39c80cc3deca2",
-  "@nx/nx-linux-arm64-gnu@npm:22.7.8": "46a6c08a47142a8ed1d2b3b784fdefb3813bba4921dc8246b973cfdf772386b4a950cb5e1b6ac10007c2df1b256c8de30bb289d7aa745cd57a147998a96de55e",
-  "@nx/nx-linux-arm64-musl@npm:22.7.8": "6dacc2727bc4e584f10e4b6936b0a89b3fdca7e7740211a42d05fa39229e69a8a7539b7514a7557e9a196116ce359a1469e67a5bf9f4934194e373fa84570ee6",
-  "@nx/nx-linux-x64-gnu@npm:22.7.8": "1f4e93f41bf9048b5dbec67a9dcd3e3d23b3c521daa80ae735b9aff32dced72331418eb92866e5716ddfbc6a9c34b9205fe1259205c38d1fa2e9396bd0e00fcc",
-  "@nx/nx-linux-x64-musl@npm:22.7.8": "5de518e71c4627d6c79aed7be304cebe6a9c8cb00b6c5971872f185a3785a078621ef12e54efdf9410d492b75ffb30751c8eba587a8109585c8f43341220cfc4",
-  "@nx/nx-win32-arm64-msvc@npm:22.7.8": "7818ecb3b9b4e3f0d9dd297f9346bdf519989cf330f882d5ec4d80367713c2f47565d7965fcd4e38e5b5cccfc09882215a1f98583e77f966966fed37b6aea1cb",
-  "@nx/nx-win32-x64-msvc@npm:22.7.8": "da4c071aa2e6379dd0b5d50d0b33c813ed15e03379d3531b817e26d99f58d6a185c313535100ed63ef8ae2b9a0cc6f1636c12fff9c66df76080dde6ad3144408",
+  "@nx/nx-darwin-arm64@npm:22.7.9": "590ee19f717dbcae164a3ef743408a546e9cd18a20205cc4476f50856c7e9ca8a2ff0be962f5cf8d07f3d96d4e289569501d94c3763df3edd88bbe779cf8defc",
+  "@nx/nx-darwin-x64@npm:22.7.9": "0854f0cb4cb90aa2de73320ad8972ee1a69f488b3209c55fe09d2f50340dca34fad019e7a1c0b22f3befe8c6db5430bef2782aefeeea1988273ac8328ad9ffa2",
+  "@nx/nx-freebsd-x64@npm:22.7.9": "ad8da47c202a8229fa049aa9953affab909521cf0599ef6f0ffe9b72ab57bc2a61df8610a3f48a5a88435521e790c6a35b6c366772ba6f336970938b4ab96fc4",
+  "@nx/nx-linux-arm-gnueabihf@npm:22.7.9": "9d73e550f6fbfaf112f5e564cf6070ed16a2a8e57707e9dec727bafee7aa25cba5dff8e3b61d4ffd2804dd2096bcb3c7121dbc960c982049614e2dc75aa09666",
+  "@nx/nx-linux-arm64-gnu@npm:22.7.9": "9d34c906bca865f42d98b5e1179669aa5f039215f5256b5fae0b466ec8855dc94b65ceae44ef300056ad42e2024e1df1b24fce5da7de6afe68b22f86e8860dde",
+  "@nx/nx-linux-arm64-musl@npm:22.7.9": "a29df3a00afcbb20e374b258a2388f98140a94ad5211c5549c650db4d73e8a8eea5f58aa57579010309f2bc257bac938232ef2ead097aa93bd74444c45e2d72c",
+  "@nx/nx-linux-x64-gnu@npm:22.7.9": "ee468cf0e9442e048b1dad72e14e05d54aa603d8124244b37d5b3bb1be898c87b39d09cd0e1d389376f548999378ba0a1e7cbe8ff71cde3654b13ebeb2d7926e",
+  "@nx/nx-linux-x64-musl@npm:22.7.9": "c16205daea32306805ccbed699ede0b612f20e69fbd8daae753b4504894ce0060770cb71b1d5e4679a242f394f461d92edfb6b4a36cc846acb8e785b8cde0e20",
+  "@nx/nx-win32-arm64-msvc@npm:22.7.9": "c7125ca3c8b9481c869f2308cebe29de8343898e2bb401e829b2842e95cf7ab6fa86b90e40bfc832cfbd57f03303bf10bde7cd4a80dbc4e86761c1d1c96375b6",
+  "@nx/nx-win32-x64-msvc@npm:22.7.9": "7136cf1b56c6b3f7ebfbfb93ae34219d371bf4a0caa35c5ce841ed7fd43a37bb97bcc5a1e206d5224551218b7e9207090809c573186ae576220c657f615f3912",
   "@unrs/resolver-binding-android-arm-eabi@npm:1.11.1": "04dd38b694c1680bfec192b499e188700398a414886a08a8a7c72815db56ac147df03d88c73ff6fff7ac3e0a01dc41978054b3622b49463e0d684c5168557fcc",
   "@unrs/resolver-binding-android-arm64@npm:1.11.1": "763626adc34dd2b4af677b5ced6493e7b2b1935351a5c9137f1c9561d11faf97b94015e6876e57e85c33ff563564314c92c0882a4780a57f2225cbbd779a695d",
   "@unrs/resolver-binding-darwin-arm64@npm:1.11.1": "03b477fdfec55dbabe488fe0962417bddaa38b028d2670053469f1d24163907b097aac15b565f6974449bee398a38d5e3e1525f2b515ce57e243149021b7aa2f",
diff --git a/pkgs/by-name/aw/aws-cdk-cli/package.nix b/pkgs/by-name/aw/aws-cdk-cli/package.nix
index d83a5c101d78..20b07bc21460 100644
--- a/pkgs/by-name/aw/aws-cdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-cdk-cli/package.nix
@@ -17,19 +17,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-cdk-cli";
-  version = "2.1139.0";
+  version = "2.1141.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cdk-cli";
     tag = "cdk@v${finalAttrs.version}";
-    hash = "sha256-1dZdTtZgur0R6Z1QtkVkpNvfddLX7ipj+H14vnGPdWw=";
+    hash = "sha256-XFUjXGeU6IcBe4eyPVMQSOBzKbENykJNkGKgkofJ/qA=";
   };
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-TOKWnH/haTxj4pEpfvYU9J+HKkP2ocyawnTMJd92ROE=";
+    hash = "sha256-OmFqTEacRRaGn0QGckPfBx5Jh924JY0rqGQuF/fGUKE=";
   };
 
   nativeBuildInputs = [
