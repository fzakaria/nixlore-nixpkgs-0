From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asleap: 0-unstable-2021-06-20 -> 0-unstable-2021-06-21
Date: Tue, 16 Dec 2025 09:04:09 +0000
Message-ID: <471295.patch.208a41e294a2@nixpkgs.nixlore.dev>
In-Reply-To: <471295@nixpkgs.nixlore.dev>
References: <471295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471295/commits/208a41e294a28d61a0096ae2552f9160dd46b7a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asleap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asleap/package.nix b/pkgs/by-name/as/asleap/package.nix
index 91b27c56e6c6..a4846f0878ff 100644
--- a/pkgs/by-name/as/asleap/package.nix
+++ b/pkgs/by-name/as/asleap/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "asleap";
-  version = "0-unstable-2021-06-20";
+  version = "0-unstable-2021-06-21";
 
   src = fetchFromGitHub {
     owner = "zackw";
