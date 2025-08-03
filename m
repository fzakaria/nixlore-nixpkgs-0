From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] [mobile] mobile.conf: tweak line ending
Date: Sun, 03 Aug 2025 13:21:50 +0000
Message-ID: <430636.patch.ea2d20522f1f@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/ea2d20522f1f10142549ed84d422d51c31354540
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calamares-nixos-extensions/src/modules/mobile/mobile.conf  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
index 5006e8bbea47..08336b0a04d9 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.conf
@@ -27,7 +27,8 @@
 ## Name of the device (e.g. PinePhone)
 # device: "(unknown)"
 
-## Partition that will be formatted and mounted (optionally with FDE) for the rootfs
+## Partition that will be formatted and mounted (optionally with FDE) for the
+## rootfs
 # targetDeviceRoot: "/dev/unknown"
 
 ######
