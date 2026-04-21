From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tor-browser: add whispersofthedawn as maintainer
Date: Tue, 21 Apr 2026 12:33:37 +0000
Message-ID: <512076.patch.2677f9eaa50b@nixpkgs.nixlore.dev>
In-Reply-To: <512076@nixpkgs.nixlore.dev>
References: <512076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512076/commits/2677f9eaa50bdc66f9a900560d08e8d1e6f338d8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor-browser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index e674e1bd00ab..bc6aea8cdb1a 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -354,6 +354,7 @@ stdenv.mkDerivation rec {
       felschr
       hax404
       panicgh
+      whispersofthedawn
     ];
     # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
     # the compound is "libre" in a strict sense (some components place certain
