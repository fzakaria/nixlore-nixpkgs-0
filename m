From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catppuccin: unstable-2025-02-21 -> unstable-2025-10-07
Date: Tue, 07 Oct 2025 12:49:03 +0000
Message-ID: <449495.patch.1e2ef0a25467@nixpkgs.nixlore.dev>
In-Reply-To: <449495@nixpkgs.nixlore.dev>
References: <449495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449495/commits/1e2ef0a254678a0eb1edba836dabaa6ff0fb6b24
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 42 +++++++++++++-------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index 9435bd31dfc6..89ce3150f6c3 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -68,16 +68,16 @@ let
       name = "bat";
       owner = "catppuccin";
       repo = "bat";
-      rev = "699f60fc8ec434574ca7451b444b880430319941";
-      hash = "sha256-6fWoCH90IGumAMc4buLRWL0N61op+AuMNN9CAR9/OdI=";
+      rev = "6810349b28055dce54076712fc05fc68da4b8ec0";
+      hash = "sha256-lJapSgRVENTrbmpVyn+UQabC9fpV1G1e+CdlJ090uvg=";
     };
 
     bottom = fetchFromGitHub {
       name = "bottom";
       owner = "catppuccin";
       repo = "bottom";
-      rev = "ed09bd5a5dd78d83acdc8ff5fdec40a6340ed1c2";
-      hash = "sha256-Vi438I+YVvoD2xzq2t9hJ9R3a+2TlDdbakjFYFtjtXQ=";
+      rev = "eadd75acd0ecad4a58ade9a1d6daa3b97ccec07c";
+      hash = "sha256-dfukdk70ug1lRGADKBnvMhkl+3tsY7F+UAwTS2Qyapk=";
     };
 
     btop = fetchFromGitHub {
@@ -100,8 +100,8 @@ let
       name = "grub";
       owner = "catppuccin";
       repo = "grub";
-      rev = "2a5c8be8185dae49dd22030df45860df8c796312";
-      hash = "sha256-20D1EcV8SWOd5BLdAc6FaQu3onha0+aS5yA/GK8Ra0g=";
+      rev = "0a37ab19f654e77129b409fed371891c01ffd0b9";
+      hash = "sha256-jgM22pvCQvb0bjQQXoiqGMgScR9AgCK3OfDF5Ud+/mk=";
     };
 
     hyprland = fetchFromGitHub {
@@ -124,16 +124,16 @@ let
       name = "kvantum";
       owner = "catppuccin";
       repo = "Kvantum";
-      rev = "a87694e0a3c97644dbb34f8835112d17b54ace68";
-      hash = "sha256-eQmEeKC+L408ajlNg3oKMnDK6Syy2GV6FrR2TN5ZBCg=";
+      rev = "c7cb144b041395e83e4f510a62526b7adfb79911";
+      hash = "sha256-YNUkri+no+rNLTJHf6cPdy4AmQLzPiRK1Jbp2o8e1LE=";
     };
 
     lazygit = fetchFromGitHub {
       name = "lazygit";
       owner = "catppuccin";
       repo = "lazygit";
-      rev = "d3c95a67ea3f778f7705d8ef814f87ac5213436d";
-      hash = "sha256-b2SoIeXT1BaoxvEeQ0VaPmnBND+7qUe342kOIkyOcAc=";
+      rev = "c24895902ec2a3cb62b4557f6ecd8e0afeed95d5";
+      hash = "sha256-4eJEOEfwLBc4EoQ32TpuhXS3QDvQ8FtT7EgpotEKV7o=";
     };
 
     lxqt = fetchFromGitHub {
@@ -156,32 +156,32 @@ let
       name = "qt5ct";
       owner = "catppuccin";
       repo = "qt5ct";
-      rev = "0442cc931390c226d143e3a6d6e77f819c68502a";
-      hash = "sha256-hXyPuI225WdMuVSeX1AwrylUzNt0VA33h8C7MoSJ+8A=";
+      rev = "cb585307edebccf74b8ae8f66ea14f21e6666535";
+      hash = "sha256-wDj6kQ2LQyMuEvTQP6NifYFdsDLT+fMCe3Fxr8S783w=";
     };
 
     refind = fetchFromGitHub {
       name = "refind";
       owner = "catppuccin";
       repo = "refind";
-      rev = "ff0b593c19bb9b469ee0ee36068b8d373f0fadc5";
-      hash = "sha256-itUMo0lA23bJzH0Ndq7L2IaEYoVdNPYxbB/VWkRfRso=";
+      rev = "e92ad6f4673e30fbc79e69c9cbe3780fb9a3f05f";
+      hash = "sha256-34+MkvWEp3xq6Di1uWKR4ieaG4t2rufnRRN1/V0WRfw=";
     };
 
     rofi = fetchFromGitHub {
       name = "rofi";
       owner = "catppuccin";
       repo = "rofi";
-      rev = "c24a212a6b07c2d45f32d01d7f10b4d88ddc9f45";
-      hash = "sha256-WGYEA4Q7UvSaRDjP/DiEtfXjvmWbewtdyJWRpjhbZgg=";
+      rev = "71fb15577ccb091df2f4fc1f65710edbc61b5a53";
+      hash = "sha256-81eeFjwM/haPjIEWkZPp1JSDwhWbWDAuKtWiCg7P9Q0=";
     };
 
     starship = fetchFromGitHub {
       name = "starship";
       owner = "catppuccin";
       repo = "starship";
-      rev = "e99ba6b210c0739af2a18094024ca0bdf4bb3225";
-      hash = "sha256-1w0TJdQP5lb9jCrCmhPlSexf0PkAlcz8GBDEsRjPRns=";
+      rev = "5906cc369dd8207e063c0e6e2d27bd0c0b567cb8";
+      hash = "sha256-FLHjbClpTqaK4n2qmepCPkb8rocaAo3qeV4Zp1hia0g=";
     };
 
     thunderbird = fetchFromGitHub {
@@ -196,8 +196,8 @@ let
       name = "waybar";
       owner = "catppuccin";
       repo = "waybar";
-      rev = "v1.1";
-      hash = "sha256-9lY+v1CTbpw2lREG/h65mLLw5KuT8OJdEPOb+NNC6Fo=";
+      rev = "ee8ed32b4f63e9c417249c109818dcc05a2e25da";
+      hash = "sha256-za0y6hcN2rvN6Xjf31xLRe4PP0YyHu2i454ZPjr+lWA=";
     };
   };
 in
@@ -213,7 +213,7 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "unstable-2025-02-21";
+    version = "unstable-2025-10-07";
 
     srcs = selectedSources;
 
