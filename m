From: "Jhony Angulo" <leohjaf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-cdk-cli: 2.1139.0 -> 2.1142.0
Date: Sun, 20 Sep 2026 03:40:11 +0000
Message-ID: <565121.patch.fc6fcc1d9c37@nixpkgs.nixlore.dev>
In-Reply-To: <565121@nixpkgs.nixlore.dev>
References: <565121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565121/commits/fc6fcc1d9c37ec532d7650bb5cabc9a4c5cd1b97
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-cdk-cli/missing-hashes.json        | 20 +++++++++----------
 pkgs/by-name/aw/aws-cdk-cli/package.nix       |  6 +++---
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json b/pkgs/by-name/aw/aws-cdk-cli/missing-hashes.json
index 4a3d0cd53f7c..d5e6ef4c90a0 100644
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
+  "@nx/nx-darwin-arm64@npm:22.7.12": "3fac1bb023b814ba59d2b9e8eca1bfccfa3b8aa664e521bb951cc70d7d04c5d27ab47ff9ac80e1031c7a77be4c8c8968a16bfcc8fb420faf8bfd7bdf29c474c0",
+  "@nx/nx-darwin-x64@npm:22.7.12": "2f1a4883363987b2b88801614a12135dede75daab5169db799e89f03eca07a7dbf315cedd453b84b3187fc046057b4e5e314d964a357899646b289bf3f0044b5",
+  "@nx/nx-freebsd-x64@npm:22.7.12": "f4951a67bea2087516f1718a241cf18c9dd0ff64d3b59c622a0ca2116684818d60c923fb592f7dfc8065dcb8ee63ec230a991fbbd1b3fc5da1422010f66bd964",
+  "@nx/nx-linux-arm-gnueabihf@npm:22.7.12": "246f7ca87c0a126634cb06e3cdb897b036e08bfdc05f72a55d80a8f1820731dbd50b37cdceb01ca6a694e12640fc52deff73597a3194e28bd30eb0203eb289a4",
+  "@nx/nx-linux-arm64-gnu@npm:22.7.12": "f8cd4759aee34e413947fa443474f2cafa9f0d569b93f25e4137ffac03352066884ba4965d8cefd5bf30ce2e0aa6fbf8e6cc34cbb86342de39a81edf345210db",
+  "@nx/nx-linux-arm64-musl@npm:22.7.12": "680bd1d9962f0fe13a9ba9eea67d14f9129eb17cae21b6360d324c8231d3e540c935774457572e26235b21636caea913edf77d58d2ca8a4cefc93a9783fd90dd",
+  "@nx/nx-linux-x64-gnu@npm:22.7.12": "99d2a0b40053e3839ca8690b158881706afaa3df3185e37d885c36bf50f5bb1b64ba0b8a3614823c976966bf383b772787345b0a9c4b2824916b4432c585ea0a",
+  "@nx/nx-linux-x64-musl@npm:22.7.12": "0ff07a8f199078479964c9f34712460d3ed854ca7f202f76cd58ec09aec453f0badd90990d65da2d432bdabb3e9d39679f55b3bfb8fbafdca50ae759aac02a73",
+  "@nx/nx-win32-arm64-msvc@npm:22.7.12": "c8db814a3e7d0571a6f9c56d869465b8dce5c046887e0420d726144042a2ce24c400b842a67d949c359ef3a57317025ce8b42cdc315495537356449aab77433e",
+  "@nx/nx-win32-x64-msvc@npm:22.7.12": "c64017c135be8d5534afaf8df1cdb3d8812c212b644e8839df84d3dae0a08af97987c494b19295a53121554e3512670a1784866b36672f13e6cd4bb0bd33190c",
   "@unrs/resolver-binding-android-arm-eabi@npm:1.11.1": "04dd38b694c1680bfec192b499e188700398a414886a08a8a7c72815db56ac147df03d88c73ff6fff7ac3e0a01dc41978054b3622b49463e0d684c5168557fcc",
   "@unrs/resolver-binding-android-arm64@npm:1.11.1": "763626adc34dd2b4af677b5ced6493e7b2b1935351a5c9137f1c9561d11faf97b94015e6876e57e85c33ff563564314c92c0882a4780a57f2225cbbd779a695d",
   "@unrs/resolver-binding-darwin-arm64@npm:1.11.1": "03b477fdfec55dbabe488fe0962417bddaa38b028d2670053469f1d24163907b097aac15b565f6974449bee398a38d5e3e1525f2b515ce57e243149021b7aa2f",
diff --git a/pkgs/by-name/aw/aws-cdk-cli/package.nix b/pkgs/by-name/aw/aws-cdk-cli/package.nix
index d83a5c101d78..7541c1d6a2ea 100644
--- a/pkgs/by-name/aw/aws-cdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-cdk-cli/package.nix
@@ -17,19 +17,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-cdk-cli";
-  version = "2.1139.0";
+  version = "2.1142.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cdk-cli";
     tag = "cdk@v${finalAttrs.version}";
-    hash = "sha256-1dZdTtZgur0R6Z1QtkVkpNvfddLX7ipj+H14vnGPdWw=";
+    hash = "sha256-6CYUcMXwP2yNsIix+2ECTX1k9nMZ3R3JeIsIjTNoYvk=";
   };
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-TOKWnH/haTxj4pEpfvYU9J+HKkP2ocyawnTMJd92ROE=";
+    hash = "sha256-lTT7hO0dZxrUlmah7d9UQEIAt/STLoH0xZ3oxx2Vh5I=";
   };
 
   nativeBuildInputs = [
