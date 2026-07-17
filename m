From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solaar: add ilkecan to maintainers
Date: Fri, 17 Jul 2026 13:01:48 +0000
Message-ID: <542940.patch.a45836187bcb@nixpkgs.nixlore.dev>
In-Reply-To: <542940@nixpkgs.nixlore.dev>
References: <542940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542940/commits/a45836187bcb807cdce1b81ac51d7804f9b79d51
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index a1b487b07fba..f3adfcdcd0df 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -111,6 +111,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       spinus
       ysndr
       oxalica
+      ilkecan
     ];
     platforms = lib.platforms.linux;
   };
