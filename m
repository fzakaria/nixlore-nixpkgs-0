From: "Michael Serajnik" <dev@mser.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-drivers: add mserajnik to maintainers
Date: Thu, 05 Nov 2026 10:41:16 +0000
Message-ID: <583570.patch.4ccbd50f20ba@nixpkgs.nixlore.dev>
In-Reply-To: <583570@nixpkgs.nixlore.dev>
References: <583570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583570/commits/4ccbd50f20bacf12219d0fa529e8a5a115272258
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index bd643d9f1c9a..e9d73e6a8338 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       aprl
       blanky0230
       keksgesicht
+      mserajnik
       XBagon
       wetisobe
     ];
