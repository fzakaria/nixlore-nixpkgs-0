From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cai: 1.1.5-unstable-2026-06-05 -> 0.5.9
Date: Sun, 05 Jul 2026 14:46:35 +0000
Message-ID: <538687.patch.4939ddb55660@nixpkgs.nixlore.dev>
In-Reply-To: <538687@nixpkgs.nixlore.dev>
References: <538687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538687/commits/4939ddb55660a16607d855516c106a281dcc0986
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cai/package.nix b/pkgs/by-name/ca/cai/package.nix
index 2bc457a2ccfd..1587e8364cc2 100644
--- a/pkgs/by-name/ca/cai/package.nix
+++ b/pkgs/by-name/ca/cai/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cai";
-  version = "1.1.5-unstable-2026-06-05";
+  version = "0.5.9";
   pyproject = true;
 
   __structuredAttrs = true;
