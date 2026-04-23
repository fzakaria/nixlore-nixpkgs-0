From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mullvad-browser: add whispersofthedawn as maintainer
Date: Thu, 23 Apr 2026 13:35:56 +0000
Message-ID: <512781.patch.eb31c6fb580a@nixpkgs.nixlore.dev>
In-Reply-To: <512781@nixpkgs.nixlore.dev>
References: <512781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512781/commits/eb31c6fb580a4a4a97eba35e144db28553e6f570
X-GitHub-Login: Hythera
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
