From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: remove excess whitespace
Date: Tue, 13 Oct 2026 14:06:58 +0000
Message-ID: <573605.patch.f5deaf24f486@nixpkgs.nixlore.dev>
In-Reply-To: <573605@nixpkgs.nixlore.dev>
References: <573605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573605/commits/f5deaf24f486912fcf227bedb1708d2aba86a87a
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index e73fa287c45b..fa43bf7c5296 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -1,5 +1,5 @@
 # This module creates a bootable ISO image containing the given NixOS
-# configuration.  The derivation for the ISO image will be placed in
+# configuration. The derivation for the ISO image will be placed in
 # config.system.build.isoImage.
 {
   config,
