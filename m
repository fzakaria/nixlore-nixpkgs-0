From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comet-gog: 0.3.1 -> 0.3.2
Date: Sun, 04 Jan 2026 21:17:29 +0000
Message-ID: <476957.patch.ddf3933b2ba8@nixpkgs.nixlore.dev>
In-Reply-To: <476957@nixpkgs.nixlore.dev>
References: <476957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476957/commits/ddf3933b2ba8ee0ba308f08bc0886a9ea932ed09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index 85aa55e6a878..ed800f78df21 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -15,9 +15,9 @@
 let
   versionInfoTable = {
     "latest" = {
-      version = "0.3.1";
-      srcHash = "sha256-asg2xp9A5abmsF+CgOa+ScK2sQwSNFQXD5Qnm76Iyhg=";
-      cargoHash = "sha256-K0lQuk2PBwnVlkRpYNo4Z7to/Lx2fY6RIlkgmMjvEtc=";
+      version = "0.3.2";
+      srcHash = "sha256-DUkeOkUf9roZGKqdjoy/DfUL1OrVfSVjMhEvfACLEoo=";
+      cargoHash = "sha256-AiBoM7rywsuokz/fmLmye630N+t1GtwZsxkmtlH5MI8=";
     };
     # version pin that is compatible with heroic
     "heroic" = {
