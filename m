From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mullvad-browser: add whispersofthedawn as maintainer
Date: Thu, 23 Apr 2026 12:54:42 +0000
Message-ID: <512770.patch.f5fd7731bfd2@nixpkgs.nixlore.dev>
In-Reply-To: <512770@nixpkgs.nixlore.dev>
References: <512770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512770/commits/f5fd7731bfd23f3d8af61e6bc4c6c69a1d760cc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc326b6c252a45b78d9ee81c986f94171da072b0)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index e70f1e3ce699..95fbab49cd3f 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -305,6 +305,7 @@ stdenv.mkDerivation rec {
       felschr
       panicgh
       sigmasquadron
+      whispersofthedawn
     ];
     # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
     # the compound is "libre" in a strict sense (some components place certain
