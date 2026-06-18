From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: add mBornand as maintainer
Date: Thu, 18 Jun 2026 19:39:17 +0000
Message-ID: <533079.patch.37747a132710@nixpkgs.nixlore.dev>
In-Reply-To: <533079@nixpkgs.nixlore.dev>
References: <533079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533079/commits/37747a1327103b260c5a52b282f5cc8eb87c3299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1b6db53021ef73bb16367242575deacec6ee00f)
---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 896157af360f..7acf0e75b074 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -32,6 +32,7 @@ in
       dwrege
       fpletz
       hythera
+      mBornand
       thbemme
     ];
     platforms = lib.platforms.unix;
