From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/xray: update configuration documentation links
Date: Tue, 10 Nov 2026 16:39:13 +0000
Message-ID: <586236.patch.671e068538f8@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236/commits/671e068538f85f7eabecc8cbc0d54777a157d407
X-GitHub-Login: yet-another-merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 20f2bc28a6fb..c6bcdb7f68b0 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -37,7 +37,7 @@ with lib;
 
           Either `settingsFile` or `settings` must be specified.
 
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
 
@@ -63,7 +63,7 @@ with lib;
 
           Either `settingsFile` or `settings` must be specified.
 
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
     };
